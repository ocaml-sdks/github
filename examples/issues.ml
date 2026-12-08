(* A repository's open issues, with their number, title and author, from
   GitHub's GraphQL API, page after page. GraphQL needs a token: set
   GITHUB_TOKEN.

   dune exec examples/issues.exe -- ocaml dune *)

module Gh = Github_lwt
open Lwt.Syntax

(* A page of the repository's open issues, after [cursor]: the issues,
   and where the page ends. A repository that does not exist is an
   error (NOT_FOUND), which fold_pages gives. *)
let page ~owner ~name cursor =
  let open Github_graphql in
  let open Graphql_select.Selection in
  Query.repository ~owner ~name
    (Repository.issues ~first:50 ?after:cursor ~states:[ `OPEN ]
       (Connection.page
          (let+ number = Issue.number and+ title = Issue.title and+ author = Issue.author Actor.login in
           (number, title, author))))
  |> Connection.or_empty

(* fold_pages asks for the pages one after the other, each from the
   previous one's end. *)
let all client ~owner ~name =
  Gh.Graphql.fold_pages client (page ~owner ~name) (fun acc issues -> Lwt.return (List.rev_append issues acc)) []
  |> Lwt.map (Result.map List.rev)

let main owner name =
  let client = Gh.Client.from_env () in
  let+ r = all client ~owner ~name in
  match r with
  | Ok issues ->
      List.iter
        (fun (n, title, author) -> Printf.printf "#%d %s (%s)\n" n title (Option.value author ~default:"ghost"))
        issues
  | Error f -> Format.eprintf "%a@." Graphql_select_openapi.pp_failure f

let () =
  match Sys.argv with
  | [| _; owner; name |] -> Lwt_main.run (main owner name)
  | _ -> prerr_endline "usage: issues OWNER REPO"
