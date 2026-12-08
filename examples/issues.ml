(* A repository's open issues, with their number, title and author, from
   GitHub's GraphQL API, page after page. GraphQL needs a token: set
   GITHUB_TOKEN.

   dune exec examples/issues.exe -- ocaml dune *)

module Gh = Github_lwt
open Lwt.Syntax

(* A page of the repository's open issues, after [cursor]: the issues,
   and where the page ends. *)
let page ~owner ~name ?cursor () =
  let open Github_graphql in
  let open Graphql_select.Selection in
  Query.repository ~owner ~name
    (Repository.issues ~first:50 ?after:cursor ~states:[ `OPEN ]
       (let+ issues =
          Connection.nodes
            (let+ number = Issue.number and+ title = Issue.title and+ author = Issue.author Actor.login in
             (number, title, author))
        and+ info = Connection.page_info in
        (issues, info)))

let rec all client ~owner ~name ?cursor acc =
  let* r = Gh.Graphql.run client (Graphql_select_openapi.Query.op (page ~owner ~name ?cursor ())) in
  match r with
  | Error f -> Lwt.return (Error f)
  | Ok None -> Lwt.return (Ok (List.rev acc))
  | Ok (Some (issues, (info : Graphql_select.Connection.page_info))) -> (
      let acc = List.rev_append issues acc in
      match info.end_cursor with
      | Some c when info.has_next_page -> all client ~owner ~name ~cursor:c acc
      | _ -> Lwt.return (Ok (List.rev acc)))

let main owner name =
  let client = Gh.Client.from_env () in
  let+ r = all client ~owner ~name [] in
  match r with
  | Ok issues ->
      List.iter
        (fun (n, title, author) -> Printf.printf "#%Ld %s (%s)\n" n title (Option.value author ~default:"ghost"))
        issues
  | Error f -> Format.eprintf "%a@." Graphql_select_openapi.pp_failure f

let () =
  match Sys.argv with
  | [| _; owner; name |] -> Lwt_main.run (main owner name)
  | _ -> prerr_endline "usage: issues OWNER REPO"
