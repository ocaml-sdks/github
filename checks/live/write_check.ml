(* Writes in a throwaway repository: an issue made with REST, commented
   and closed with GraphQL mutations; a draft release, an asset uploaded,
   downloaded back (a redirect to storage, without the credentials), and
   both deleted. The closed issue stays.

   GITHUB_TOKEN=... CHECK_REPO=owner/repo dune exec ./checks/live/write_check.exe *)
open Common
module A = Github_api
open Lwt.Syntax

let owner, repo = repository ()
let _ = env "GITHUB_TOKEN"
let client = Gh.Client.from_env ~log ()
let stamp = Printf.sprintf "%.0f" (Unix.time ())

let issue () =
  let* issue =
    rest client "issues.create (REST)"
      (A.Issues.create ~owner ~repo
         ~body:
           (A.Issues.Create_body.make ~title:("SDK check " ^ stamp)
              ~body:"Made and closed by github-api's write check." ())
         ())
      (fun (i : A.Issue.t) -> Printf.sprintf "#%d" i.number)
  in
  match issue with
  | None -> Lwt.return_unit
  | Some i ->
      let open Github_graphql in
      let id = Id.of_string i.node_id in
      let* _ =
        mutation client "addComment (GraphQL)"
          (Mutation.add_comment
             ~input:
               (Add_comment_input.make ~subject_id:id
                  ~body:"A comment from the GraphQL API." ())
             Add_comment_payload.client_mutation_id)
          (fun _ -> "added")
      in
      let* _ =
        mutation client "closeIssue (GraphQL)"
          (Mutation.close_issue
             ~input:
               (Close_issue_input.make ~issue_id:id ~state_reason:`COMPLETED ())
             (Close_issue_payload.issue Issue.state))
          (function Some (Some `CLOSED) -> "closed" | _ -> "not closed?")
      in
      Lwt.map ignore
        (rest client "issues.get (REST)"
           (A.Issues.get ~owner ~repo ~issue_number:i.number ())
           (fun (i : A.Issue.t) -> Printf.sprintf "#%d is %s" i.number i.state))

let release () =
  let* release =
    rest client "repos.create_release (a draft)"
      (A.Repos.create_release ~owner ~repo
         ~body:
           (A.Repos.Create_release_body.make ~tag_name:("sdk-check-" ^ stamp)
              ~draft:true ())
         ())
      (fun (r : A.Release.t) -> Printf.sprintf "release %Ld" r.id)
  in
  match release with
  | None -> Lwt.return_unit
  | Some r ->
      (* Every byte, to see that none is changed on the way. *)
      let data = String.init 256 Char.chr ^ "the end\n" in
      let* asset =
        rest client "repos.upload_release_asset (uploads.github.com)"
          (A.Repos.upload_release_asset ~owner ~repo ~release_id:r.id
             ~name:"check.bin" ~content_type:"application/x-sdk-check"
             ~body:data ()) (fun (a : A.Release_asset.t) ->
            Printf.sprintf "%s, %Ld bytes, %s" a.name a.size a.content_type)
      in
      let* () =
        match asset with
        | None -> Lwt.return_unit
        | Some a ->
            let* d =
              rest client "repos.get_release_asset_bytes"
                (A.Repos.get_release_asset_bytes ~owner ~repo ~asset_id:a.id ())
                (fun s -> Printf.sprintf "%d bytes" (String.length s))
            in
            (match d with
            | Some s when s = data ->
                ok "the asset's bytes" "the same as those uploaded"
            | Some _ ->
                fail "the asset's bytes" Format.pp_print_string
                  "not those uploaded"
            | None -> ());
            let+ _ =
              rest client "repos.delete_release_asset"
                (A.Repos.delete_release_asset ~owner ~repo ~asset_id:a.id ())
                (fun () -> "deleted")
            in
            ()
      in
      let+ _ =
        rest client "repos.delete_release"
          (A.Repos.delete_release ~owner ~repo ~release_id:r.id ()) (fun () ->
            "deleted")
      in
      ()

let () =
  Lwt_main.run
    (let* () = issue () in
     release ());
  summary ()
