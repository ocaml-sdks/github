(* A GitHub App: its JWT (the app itself), then an installation token
   from the credentials provider, as the README's app_client does. The
   token is asked for once, and kept for the next requests.

   APP_ID=123456 APP_KEY=path/to/key.pem CHECK_REPO=owner/repo \
     dune exec ./checks/live/app_check.exe *)
open Common
module A = Github_api
open Lwt.Syntax

module Lock = struct
  type t = Lwt_mutex.t

  let create = Lwt_mutex.create
  let with_lock = Lwt_mutex.with_lock
end

module App = Github_app.Make (Github_lwt.Runner) (Lock)

let owner, repo = repository ()
let app = env "APP_ID"
let pem = In_channel.with_open_bin (env "APP_KEY") In_channel.input_all

(* The requests for installation tokens. *)
let token_requests = ref 0

let tokens_log = function
  | Openapi_runner.Log.Request { url; attempt = 1; _ }
    when String.ends_with ~suffix:"/access_tokens" url ->
      incr token_requests
  | _ -> ()

let main () =
  match Openapi_jwt.key_of_pem pem with
  | Error m ->
      Lwt.return (fail "Openapi_jwt.key_of_pem" Format.pp_print_string m)
  | Ok key -> (
      ok "Openapi_jwt.key_of_pem" "read";
      let sign data = Lwt.return (Openapi_jwt.signer key data) in
      let tokens = Gh.Client.make ~log:tokens_log (Openapi_runner.Headers []) in
      let as_app name op show =
        Lwt.map
          (function
            | Ok v ->
                ok name (show v);
                Some v
            | Error e ->
                fail name Openapi_runner.pp_error e;
                None)
          (App.run_as_app tokens ~app sign op)
      in
      let* _ =
        as_app "apps.get_authenticated (JWT)" (A.Apps.get_authenticated ())
          (fun (a : A.Integration.t) ->
            Printf.sprintf "%s (%s)" a.name (Option.value a.slug ~default:"-"))
      in
      let* installation =
        as_app "apps.get_repo_installation (JWT)"
          (A.Apps.get_repo_installation ~owner ~repo ())
          (fun (i : A.Installation.t) -> Printf.sprintf "installation %Ld" i.id)
      in
      match installation with
      | None -> Lwt.return_unit
      | Some i ->
          let credentials =
            App.installation tokens ~app sign ~installation_id:i.id
          in
          let client =
            Gh.Client.make ~credentials (Openapi_runner.Headers [])
          in
          let* _ =
            rest client "apps.list_repos_accessible_to_installation (token)"
              (A.Apps.list_repos_accessible_to_installation ()) (fun _ ->
                "decoded")
          in
          let* _ =
            rest client "repos.get (token)" (A.Repos.get ~owner ~repo ())
              (fun (r : A.Full_repository.t) -> r.full_name)
          in
          let+ _ =
            rest client "repos.list_branches (token)"
              (A.Repos.list_branches ~owner ~repo ()) (fun _ -> "decoded")
          in
          if !token_requests = 1 then
            ok "installation tokens"
              "asked for once, kept for the next requests"
          else
            fail "installation tokens" Format.pp_print_string
              (Printf.sprintf "asked for %d times" !token_requests))

let () =
  Lwt_main.run (main ());
  summary ()
