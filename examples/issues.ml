(* A repository's open issues, with their number, title and labels, from
   GitHub's GraphQL API, page after page. GraphQL needs a token: set
   GITHUB_TOKEN.

   dune exec examples/issues.exe -- ocaml dune *)

module Gh = Github_lwt
open Lwt.Syntax

(* The first page of the repository's open issues, 50 of them, each with
   the first page of its labels, 10 of them. Each page carries the query
   of the next one. *)
let query ~owner ~name =
  let open Github_graphql in
  let open Graphql_select.Selection in
  Query.repository ~owner ~name
    (Repository.issues_paged ~first:50 ~states:[ `OPEN ]
       (let+ number = Issue.number
        and+ title = Issue.title
        and+ labels = Issue.labels_paged ~first:10 Label.name in
        (number, title, labels)))

(* drain gets all the pages of the issues, one after the other.

   Most issues have fewer than 10 labels, so their first page holds them
   all. For the others, drain_all gets the rest of their labels: it asks
   for the next page of up to ten issues in a single request, rather than
   one request per issue. *)
let all client ~owner ~name =
  let* r = Gh.Graphql.query client (query ~owner ~name) in
  match r with
  | Error f -> Lwt.return (Error f)
  | Ok None -> Lwt.return (Ok [])
  | Ok (Some page) -> (
      let* issues = Gh.Graphql.drain client page in
      match issues with
      | Error f -> Lwt.return (Error f)
      | Ok issues ->
          let+ labels =
            Gh.Graphql.drain_all client
              (List.map (fun (_, _, page) -> page) issues)
          in
          List.fold_right2
            (fun (number, title, _) l acc ->
              match (l, acc) with
              | Ok l, Ok acc -> Ok ((number, title, l) :: acc)
              | Error f, _ | _, Error f -> Error f)
            issues labels (Ok []))

let main owner name =
  let graphql = Gh.Graphql.Client.make (Gh.Client.from_env ()) in
  let+ r = all graphql ~owner ~name in
  match r with
  | Ok issues ->
      List.iter
        (fun (n, title, labels) ->
          Printf.printf "#%d %s%s\n" n title
            (if labels = [] then "" else " [" ^ String.concat ", " labels ^ "]"))
        issues
  | Error f -> Format.eprintf "%a@." Graphql_select_openapi.Failure.pp f

let () =
  match Sys.argv with
  | [| _; owner; name |] -> Lwt_main.run (main owner name)
  | _ -> prerr_endline "usage: issues OWNER REPO"
