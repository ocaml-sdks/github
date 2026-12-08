(* Reads only, with a token: REST requests that need one, the rate
   limits, the response cache (a 304 the second time), and GraphQL,
   with fold_pages. About 12 requests. Prints no token.

   GITHUB_TOKEN=... dune exec ./checks/live/token_check.exe *)
module Gh = Github_lwt
module A = Github_api
module G = Graphql_select_openapi
open Lwt.Syntax

let failures = ref 0
let fail name pp e = incr failures; Format.printf "FAIL  %s: %a@." name pp e

(* The responses' statuses, and whether a 304 was answered from the cache. *)
let log = function
  | Openapi_runner.Log.Response { status; cached; url; _ } when String.ends_with ~suffix:"/repos/ocaml/dune" url ->
      Printf.printf "      (GET /repos/ocaml/dune: %d%s)\n%!" status (if cached then ", 304 answered from the cache" else "")
  | _ -> ()

let () =
  match Sys.getenv_opt "GITHUB_TOKEN" with
  | None | Some "" -> prerr_endline "Set GITHUB_TOKEN."; exit 2
  | Some _ -> ()

let client = Gh.Client.from_env ~cache:(Openapi_runner.Cache.lru ()) ~log ()

let rest : type a. string -> a Openapi_runtime.op -> (a -> string) -> unit Lwt.t =
 fun name op show ->
  let+ r = Gh.Runner.run client op in
  match r with Ok v -> Printf.printf "ok    %s: %s\n%!" name (show v) | Error e -> fail name Openapi_runner.pp_error e

let graphql name q show =
  let+ r = Gh.Graphql.run client (G.Query.op q) in
  match r with Ok v -> Printf.printf "ok    %s: %s\n%!" name (show v) | Error e -> fail name G.pp_failure e

let main () =
  print_endline "== REST";
  let* () = rest "users.get_authenticated" (A.Users.get_authenticated ()) (fun _ -> "decoded") in
  let* () =
    rest "activity.list_stargazers_for_repo" (A.Activity.list_stargazers_for_repo ~owner:"ocaml" ~repo:"dune" ~per_page:100 ())
      (fun _ -> "decoded")
  in
  let* () =
    rest "rate_limit.get" (A.Rate_limit.get ()) (fun (r : A.Rate_limit_overview.t) ->
        let c = r.resources.core in
        Printf.sprintf "core %d of %d left%s" c.remaining c.limit
          (match r.resources.graphql with Some g -> Printf.sprintf ", graphql %d of %d" g.remaining g.limit | None -> ""))
  in
  print_endline "== The cache: the same request twice";
  let* () = rest "repos.get" (A.Repos.get ~owner:"ocaml" ~repo:"dune" ()) (fun r -> r.full_name) in
  let* () = rest "repos.get again" (A.Repos.get ~owner:"ocaml" ~repo:"dune" ()) (fun r -> r.full_name) in
  print_endline "== GraphQL";
  let open Github_graphql in
  let open Graphql_select.Selection in
  let* () =
    graphql "viewer, a repository and an issue"
      (let+ _login = Query.viewer User.login
       and+ stars = Query.repository ~owner:"ocaml" ~name:"dune" Repository.stargazer_count
       and+ title = Query.repository ~owner:"ocaml" ~name:"dune" (Repository.issue ~number:1 Issue.title)
       and+ cost = Query.rate_limit (let+ c = Rate_limit.cost and+ r = Rate_limit.remaining in (c, r)) in
       (stars, Option.join title, cost))
      (fun (stars, title, cost) ->
        Printf.sprintf "%s stars; issue #1: %s; %s"
          (match stars with Some n -> string_of_int n | None -> "?")
          (Option.value title ~default:"-")
          (match cost with Some (c, r) -> Printf.sprintf "cost %d, %d points left" c r | None -> "no rate limit"))
  in
  let open_issues ~name after =
    Query.repository ~owner:"ocaml" ~name
      (Repository.issues ~first:100 ?after ~states:[ `OPEN ] (Connection.page Issue.number))
    |> Connection.or_empty
  in
  let pages = ref 0 in
  let count acc l = incr pages; Lwt.return (acc + List.length l) in
  let* r = Gh.Graphql.fold_pages client (open_issues ~name:"dune") count 0 in
  (match r with
  | Ok n -> Printf.printf "ok    fold_pages, ocaml/dune's open issues: %d in %d pages\n%!" n !pages
  | Error e -> fail "fold_pages" G.pp_failure e);
  pages := 0;
  let* r = Gh.Graphql.fold_pages client (open_issues ~name:"no-such-repository-x7q") count 0 in
  (match r with
  | Ok n -> Printf.printf "ok    fold_pages, a repository that does not exist: %d issues in %d pages\n%!" n !pages
  | Error e -> Format.printf "note  fold_pages, a repository that does not exist: %a@." G.pp_failure e);
  Lwt.return (Printf.printf "%d failure(s)\n" !failures)

let () = Lwt_main.run (main ())
