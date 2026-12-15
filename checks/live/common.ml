(* What the checks share: the repository, the results, the client. *)
module Gh = Github_lwt

let env name =
  match Sys.getenv_opt name with
  | Some v when v <> "" -> v
  | _ ->
      Printf.eprintf "Set %s.\n" name;
      exit 2

let repository () =
  match String.split_on_char '/' (env "CHECK_REPO") with
  | [ owner; repo ] -> (owner, repo)
  | _ ->
      prerr_endline "CHECK_REPO is owner/repo.";
      exit 2

let failures = ref 0
let ok name s = Printf.printf "ok    %s: %s\n%!" name s

let fail name pp e =
  incr failures;
  Format.printf "FAIL  %s: %a@." name pp e

(* The host of a URL, not its query (a storage URL's is a signature). *)
let host url =
  match String.index_opt url '/' with
  | Some i when i + 1 < String.length url && url.[i + 1] = '/' -> (
      let rest = String.sub url (i + 2) (String.length url - i - 2) in
      match String.index_opt rest '/' with
      | Some j -> String.sub rest 0 j
      | None -> rest)
  | _ -> url

let log = function
  | Openapi_runner.Log.Redirect { status; location; _ } ->
      Printf.printf "      (redirect %d to %s)\n%!" status (host location)
  | _ -> ()

let rest client name op show =
  Lwt.map
    (function
      | Ok v ->
          ok name (show v);
          Some v
      | Error e ->
          fail name Openapi_runner.pp_error e;
          None)
    (Gh.Runner.run client op)

let mutation client name m show =
  Lwt.map
    (function
      | Ok v ->
          ok name (show v);
          Some v
      | Error e ->
          fail name Graphql_select_openapi.Failure.pp e;
          None)
    (Gh.Graphql.mutation (Gh.Graphql.Client.make client) m)

let summary () = Printf.printf "%d failure(s)\n" !failures
