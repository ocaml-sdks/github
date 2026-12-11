(* The REST bindings without network: the requests that some operations
   build, and the examples of GitHub's description decoded with their
   operation's codec. *)

module R = struct
  include Openapi_runtime
  include Openapi_runner
end

let request op =
  let r =
    R.to_http
      ~base_url:(Option.value op.R.base_url ~default:"https://api.github.com")
      ~auth:(R.Token "t") op
  in
  Printf.printf "%s %s\n" r.meth r.url

(* The description, and the example of an operation's response. *)
let spec =
  In_channel.with_open_bin "../gen/spec/api.github.com.json" (fun ic ->
      match
        Jsont_bytesrw.decode_string Jsont.json (In_channel.input_all ic)
      with
      | Ok j -> j
      | Error e -> failwith e)

let mem k (j : Jsont.json) =
  match j with
  | Object (ms, _) -> (
      match List.find_opt (fun ((n, _), _) -> n = k) ms with
      | Some (_, v) -> v
      | None -> raise Not_found)
  | _ -> raise Not_found

let deref (j : Jsont.json) =
  match j with
  | Object _ -> (
      match mem "$ref" j with
      | String (r, _) ->
          List.fold_left
            (fun j k -> mem k j)
            spec
            (List.tl (String.split_on_char '/' r))
      | _ -> j
      | exception Not_found -> j)
  | _ -> j

let example ~path ~meth ~status =
  let r =
    deref
      (mem status (mem "responses" (mem meth (mem path (mem "paths" spec)))))
  in
  let examples = mem "examples" (mem "application/json" (mem "content" r)) in
  match examples with
  | Object ((_, e) :: _, _) -> mem "value" (deref e)
  | _ -> raise Not_found

let decode name ~path ~meth ?(status = "200") ?(headers = []) op show =
  let body =
    match
      Jsont_bytesrw.encode_string Jsont.json (example ~path ~meth ~status)
    with
    | Ok s -> s
    | Error e -> failwith e
  in
  match R.of_http ~headers op ~status:(int_of_string status) body with
  | Ok v -> Printf.printf "%s: %s\n" name (show v)
  | Error e -> Format.printf "%s: %a@." name R.pp_error e

let () =
  print_endline "Requests:";
  request (Github_api.Repos.get ~owner:"ocaml" ~repo:"dune" ());
  (* Small integers are ints, ids int64s. *)
  request
    (Github_api.Issues.list_for_repo ~owner:"ocaml" ~repo:"dune" ~per_page:100
       ~page:2 ());
  request
    (Github_api.Issues.get_comment ~owner:"ocaml" ~repo:"dune"
       ~comment_id:3_000_000_000L ());
  (* Git refs and file paths keep their slashes. *)
  request
    (Github_api.Git.get_ref ~owner:"ocaml" ~repo:"dune" ~ref:"heads/main" ());
  request
    (Github_api.Repos.get_content ~owner:"ocaml" ~repo:"dune"
       ~path:"src/dune_rules/dune" ());
  (* Release assets go to another host, with their own media type. *)
  let upload =
    Github_api.Repos.upload_release_asset ~owner:"o" ~repo:"r" ~release_id:1L
      ~name:"a.zip" ~content_type:"application/zip" ~body:"PK" ()
  in
  request upload;
  (match upload.body with
  | Some (Raw_body { content_type; _ }) ->
      Printf.printf "  Content-Type: %s\n" content_type
  | _ -> print_endline "  no raw body?!");
  print_endline "Responses:";
  decode "repository" ~path:"/repos/{owner}/{repo}" ~meth:"get"
    (Github_api.Repos.get ~owner:"o" ~repo:"r" ())
    (fun (r : Github_api.Full_repository.t) ->
      Printf.sprintf "%s, %d stars" r.full_name r.stargazers_count);
  decode "issues" ~path:"/repos/{owner}/{repo}/issues" ~meth:"get"
    ~headers:
      [
        ( "link",
          {|<https://api.github.com/repositories/1/issues?page=2>; rel="next"|}
        );
      ]
    (Github_api.Issues.list_for_repo ~owner:"o" ~repo:"r" ())
    (fun (p : Github_api.Issue.t R.page) ->
      Printf.sprintf "%s; next page: %s"
        (String.concat ", "
           (List.map
              (fun (i : Github_api.Issue.t) ->
                Printf.sprintf "#%d %s" i.number i.title)
              p.items))
        (match p.info with Some { cursor = Some c; _ } -> c | _ -> "none"));
  decode "workflow runs" ~path:"/repos/{owner}/{repo}/actions/runs" ~meth:"get"
    (Github_api.Actions.list_workflow_runs_for_repo ~owner:"o" ~repo:"r" ())
    (fun (p : Github_api.Workflow_run.t R.page) ->
      Printf.sprintf "%d runs of %s" (List.length p.items)
        (match p.info with
        | Some { total_count = Some n; _ } -> string_of_int n
        | _ -> "?"));
  decode "content" ~path:"/repos/{owner}/{repo}/contents/{path}" ~meth:"get"
    (Github_api.Repos.get_content ~owner:"o" ~repo:"r" ~path:"README.md" ())
    (function
    | Github_api.Repos.Get_content_response.Content_file f -> "file " ^ f.path
    | List l -> Printf.sprintf "directory of %d" (List.length l)
    | _ -> "other");
  decode "release asset"
    ~path:"/repos/{owner}/{repo}/releases/{release_id}/assets" ~meth:"post"
    ~status:"201" upload (fun (a : Github_api.Release_asset.t) ->
      a.name ^ ", " ^ a.content_type);
  (* Yes or no. *)
  let starred =
    Github_api.Activity.check_repo_is_starred_by_authenticated_user ~owner:"o"
      ~repo:"r" ()
  in
  List.iter
    (fun status ->
      match R.of_http starred ~status "" with
      | Ok b -> Printf.printf "starred, %d: %b\n" status b
      | Error e -> Format.printf "starred, %d: %a@." status R.pp_error e)
    [ 204; 404 ]
