(* Reads only, with a token: REST requests that need one, the rate
   limits, the response cache (a 304 the second time), and GraphQL,
   with fold_pages, and with the pages of the _paged variants: the labels
   of a few issues, one a page, against those that one page of 100 gives,
   and the second pages of issues and of a search. About 30 requests.
   Prints no token.

   GITHUB_TOKEN=... dune exec ./checks/live/token_check.exe *)
module Gh = Github_lwt
module A = Github_api
module G = Graphql_select_openapi
open Lwt.Syntax

let failures = ref 0

let fail name pp e =
  incr failures;
  Format.printf "FAIL  %s: %a@." name pp e

(* The responses' statuses, and whether a 304 was answered from the cache. *)
let log = function
  | Openapi_runner.Log.Response { status; cached; url; _ }
    when String.ends_with ~suffix:"/repos/ocaml/dune" url ->
      Printf.printf "      (GET /repos/ocaml/dune: %d%s)\n%!" status
        (if cached then ", 304 answered from the cache" else "")
  | _ -> ()

let () =
  match Sys.getenv_opt "GITHUB_TOKEN" with
  | None | Some "" ->
      prerr_endline "Set GITHUB_TOKEN.";
      exit 2
  | Some _ -> ()

let client = Gh.Client.from_env ~cache:(Openapi_runner.Cache.lru ()) ~log ()
let gql = Gh.Graphql.Client.make client

let rest : type a. string -> a Openapi_runtime.op -> (a -> string) -> unit Lwt.t
    =
 fun name op show ->
  let+ r = Gh.Runner.run client op in
  match r with
  | Ok v -> Printf.printf "ok    %s: %s\n%!" name (show v)
  | Error e -> fail name Openapi_runner.pp_error e

let graphql name q show =
  let+ r = Gh.Graphql.query gql q in
  match r with
  | Ok v -> Printf.printf "ok    %s: %s\n%!" name (show v)
  | Error e -> fail name G.Failure.pp e

let main () =
  print_endline "== REST";
  let* () =
    rest "users.get_authenticated" (A.Users.get_authenticated ()) (fun _ ->
        "decoded")
  in
  let* () =
    rest "activity.list_repos_starred_by_authenticated_user"
      (A.Activity.list_repos_starred_by_authenticated_user ~per_page:100 ())
      (fun p ->
        Printf.sprintf "%d repositories on the first page" (List.length p.items))
  in
  let* () =
    rest "rate_limit.get" (A.Rate_limit.get ())
      (fun (r : A.Rate_limit_overview.t) ->
        let c = r.resources.core in
        Printf.sprintf "core %d of %d left%s" c.remaining c.limit
          (match r.resources.graphql with
          | Some g -> Printf.sprintf ", graphql %d of %d" g.remaining g.limit
          | None -> ""))
  in
  print_endline "== The cache: the same request twice";
  let* () =
    rest "repos.get" (A.Repos.get ~owner:"ocaml" ~repo:"dune" ()) (fun r ->
        r.full_name)
  in
  let* () =
    rest "repos.get again" (A.Repos.get ~owner:"ocaml" ~repo:"dune" ())
      (fun r -> r.full_name)
  in
  print_endline "== GraphQL";
  let open Github_graphql in
  let open Graphql_select.Selection in
  let* () =
    graphql "viewer, a repository and an issue"
      (let+ _login = Query.viewer User.login
       and+ stars =
         Query.repository ~owner:"ocaml" ~name:"dune" Repository.stargazer_count
       and+ title =
         Query.repository ~owner:"ocaml" ~name:"dune"
           (Repository.issue ~number:1 Issue.title)
       and+ cost =
         Query.rate_limit
           (let+ c = Rate_limit.cost and+ r = Rate_limit.remaining in
            (c, r))
       in
       (stars, Option.join title, cost))
      (fun (stars, title, cost) ->
        Printf.sprintf "%s stars; issue #1: %s; %s"
          (match stars with Some n -> string_of_int n | None -> "?")
          (Option.value title ~default:"-")
          (match cost with
          | Some (c, r) -> Printf.sprintf "cost %d, %d points left" c r
          | None -> "no rate limit"))
  in
  let open_issues ~name after =
    Query.repository ~owner:"ocaml" ~name
      (Repository.issues ~first:100 ?after ~states:[ `OPEN ]
         (Connection.page Issue.number))
    |> Connection.or_empty
  in
  let pages = ref 0 in
  let count acc l =
    incr pages;
    Lwt.return (acc + List.length l)
  in
  let* r = Gh.Graphql.fold_pages gql (open_issues ~name:"dune") count 0 in
  (match r with
  | Ok n ->
      Printf.printf
        "ok    fold_pages, ocaml/dune's open issues: %d in %d pages\n%!" n
        !pages
  | Error e -> fail "fold_pages" G.Failure.pp e);
  pages := 0;
  let* r =
    Gh.Graphql.fold_pages gql
      (open_issues ~name:"no-such-repository-x7q")
      count 0
  in
  (match r with
  | Ok n ->
      Printf.printf
        "ok    fold_pages, a repository that does not exist: %d issues in %d \
         pages\n\
         %!"
        n !pages
  | Error e ->
      Format.printf "note  fold_pages, a repository that does not exist: %a@."
        G.Failure.pp e);
  print_endline "== GraphQL pages";
  (* Each issue that has more than one label gets the others with queries
     of its own, through node(id:): they must be those that a page of 100
     gives, in the same order. *)
  let* r =
    Gh.Graphql.query gql
      (Query.repository ~owner:"ocaml" ~name:"dune"
         (Repository.issues_paged ~first:5 ~states:[ `OPEN ]
            (let+ number = Issue.number
             and+ all = Issue.labels ~first:100 (Connection.nodes Label.name)
             and+ labels = Issue.labels_paged ~first:1 Label.name in
             (number, Option.value all ~default:[], labels))))
  in
  let numbers (l : (int * _ * _) list) = List.map (fun (n, _, _) -> n) l in
  let* () =
    match r with
    | Error e -> Lwt.return (fail "issues_paged" G.Failure.pp e)
    | Ok None ->
        Lwt.return (fail "issues_paged" Format.pp_print_string "no repository")
    | Ok (Some issues) -> (
        let pages = ref 0 and labels = ref 0 in
        let* () =
          Lwt_list.iter_s
            (fun (number, all, page) ->
              let* r =
                Gh.Graphql.fold_next gql page
                  (fun acc l ->
                    incr pages;
                    Lwt.return (acc @ l))
                  []
              in
              match r with
              | Ok l when l = all ->
                  labels := !labels + List.length l;
                  Lwt.return_unit
              | Ok l ->
                  Lwt.return
                    (fail
                       (Printf.sprintf "labels_paged, issue #%d" number)
                       Format.pp_print_string
                       (Printf.sprintf "[%s], but a page of 100 gives [%s]"
                          (String.concat ", " l) (String.concat ", " all)))
              | Error e ->
                  Lwt.return
                    (fail
                       (Printf.sprintf "labels_paged, issue #%d" number)
                       G.Failure.pp e))
            issues.items
        in
        let n = List.length issues.items in
        Printf.printf
          "ok    labels_paged ~first:1: %d labels of %d issues, in %d pages, \
           %d of them through node(id:)\n\
           %!"
          !labels n !pages (!pages - n);
        match issues.next with
        | None ->
            Lwt.return
              (fail "issues_paged" Format.pp_print_string "no next page")
        | Some q -> (
            let* r = Gh.Graphql.query gql q in
            Lwt.return
            @@
            match r with
            | Error e -> fail "issues_paged, the next page" G.Failure.pp e
            | Ok next ->
                let first = numbers issues.items
                and second = numbers next.items in
                if
                  second <> []
                  && List.for_all (fun n -> not (List.mem n first)) second
                then
                  Printf.printf "ok    issues_paged, the next page: #%s\n%!"
                    (String.concat ", #" (List.map string_of_int second))
                else
                  fail "issues_paged, the next page" Format.pp_print_string
                    (Printf.sprintf "#%s after #%s"
                       (String.concat ", #" (List.map string_of_int second))
                       (String.concat ", #" (List.map string_of_int first)))))
  in
  (* Under Query: the next page repeats the field with the next cursor. *)
  let search =
    Query.search_paged ~first:3 ~query:"repo:ocaml/dune is:issue" ~type_:`ISSUE
      (Search_result_item.on_issue Issue.number)
  in
  let* r = Gh.Graphql.query gql search in
  let* () =
    match r with
    | Error e -> Lwt.return (fail "search_paged" G.Failure.pp e)
    | Ok first -> (
        match first.next with
        | None ->
            Lwt.return
              (fail "search_paged" Format.pp_print_string "no next page")
        | Some q -> (
            let* r = Gh.Graphql.query gql q in
            Lwt.return
            @@
            match r with
            | Error e -> fail "search_paged, the next page" G.Failure.pp e
            | Ok second ->
                let ids l = List.filter_map Fun.id l in
                let a = ids first.items and b = ids second.items in
                if
                  List.length a = 3
                  && List.length b = 3
                  && List.for_all (fun n -> not (List.mem n a)) b
                then
                  Printf.printf "ok    search_paged: #%s, then #%s\n%!"
                    (String.concat ", #" (List.map string_of_int a))
                    (String.concat ", #" (List.map string_of_int b))
                else
                  fail "search_paged" Format.pp_print_string
                    "pages that overlap, or not of 3 issues"))
  in
  Lwt.return (Printf.printf "%d failure(s)\n" !failures)

let () = Lwt_main.run (main ())
