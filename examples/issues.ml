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
       (let+ number = Issue.number and+ title = Issue.title and+ labels = Issue.labels_paged ~first:10 Label.name in
        (number, title, labels)))

(* drain runs the next queries until the last page. The next pages of an
   issue's labels, for an issue that has more than 10, come from a query of
   their own, which asks for that issue's labels alone. *)
let all client ~owner ~name =
  let* r = Gh.Graphql.run client (Graphql_select_openapi.Query.op (query ~owner ~name)) in
  match r with
  | Error f -> Lwt.return (Error f)
  | Ok None -> Lwt.return (Ok [])
  | Ok (Some page) -> (
      let* issues = Gh.Graphql.drain client page in
      match issues with
      | Error f -> Lwt.return (Error f)
      | Ok issues ->
          let rec labels acc = function
            | [] -> Lwt.return (Ok (List.rev acc))
            | (number, title, page) :: rest -> (
                let* l = Gh.Graphql.drain client page in
                match l with Error f -> Lwt.return (Error f) | Ok l -> labels ((number, title, l) :: acc) rest)
          in
          labels [] issues)

let main owner name =
  let client = Gh.Client.from_env () in
  let+ r = all client ~owner ~name in
  match r with
  | Ok issues ->
      List.iter
        (fun (n, title, labels) ->
          Printf.printf "#%d %s%s\n" n title (if labels = [] then "" else " [" ^ String.concat ", " labels ^ "]"))
        issues
  | Error f -> Format.eprintf "%a@." Graphql_select_openapi.pp_failure f

let () =
  match Sys.argv with
  | [| _; owner; name |] -> Lwt_main.run (main owner name)
  | _ -> prerr_endline "usage: issues OWNER REPO"
