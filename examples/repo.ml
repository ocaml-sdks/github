(* A repository's description, stars and latest release, and its last
   five open issues and pull requests (GitHub lists both as issues),
   without a token: GitHub serves public data to anyone, 60 requests an
   hour.

   dune exec examples/repo.exe -- ocaml dune *)

module Gh = Github_lwt
open Lwt.Syntax

let main owner repo =
  let client = Gh.Client.make (Openapi_runner.Headers []) in
  let* r = Gh.run client (Github_api.Repos.get ~owner ~repo ()) in
  Printf.printf "%s: %s\n%d stars\n" r.full_name
    (Option.value r.description ~default:"")
    r.stargazers_count;
  let* release =
    Gh.run client (Github_api.Repos.get_latest_release ~owner ~repo ())
  in
  Printf.printf "Latest release: %s\n"
    (Option.value release.name ~default:release.tag_name);
  let+ page =
    Gh.run client
      (Github_api.Issues.list_for_repo ~owner ~repo ~state:Open ~per_page:5 ())
  in
  List.iter
    (fun (i : Github_api.Issue.t) -> Printf.printf "#%d %s\n" i.number i.title)
    page.items

let () =
  match Sys.argv with
  | [| _; owner; repo |] -> Lwt_main.run (main owner repo)
  | _ -> prerr_endline "usage: repo OWNER REPO"
