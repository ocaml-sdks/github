(* User access tokens of a GitHub App, through OAuth:
   - the device flow: the program shows a code, which you enter at
     https://github.com/login/device;
   - the refresh of the token, without the client secret since the device
     flow gave it: the new tokens work, the old access token and the old
     refresh token no longer do;
   - the credentials provider, with a token that it takes for expired: it
     refreshes it once, and hands the new one to on_refresh;
   - with APP_CLIENT_SECRET, a device code asked for with the client
     secret, which GitHub must accept, and the web flow: the browser opens
     the authorization page and comes back to 127.0.0.1.

   The app's settings must enable the device flow, and for the web flow,
   have the Redirect URI http://127.0.0.1/callback, which GitHub matches
   whatever the port that the listener gets. Run it in a terminal,
   since it waits for you:

   APP_CLIENT_ID=Iv23li... [APP_CLIENT_SECRET=...] \
     dune exec ./checks/live/oauth_check.exe

   With ONLY=web, only the web flow runs: after revoking the app's
   authorization (Settings, Applications, Authorized GitHub Apps), GitHub
   then shows its authorization page, which the device flow would
   otherwise have answered already. *)
open Common
module A = Github_api
module O = Openapi_oauth2
open Lwt.Syntax

module Lock = struct
  type t = Lwt_mutex.t

  let create = Lwt_mutex.create
  let with_lock = Lwt_mutex.with_lock
  let protect f = Lwt.no_cancel (f ())
end

module Oauth = O.Make (Gh.Runner) (Lock)

let client_id = env "APP_CLIENT_ID"

let client_secret =
  match Sys.getenv_opt "APP_CLIENT_SECRET" with
  | Some "" | None -> None
  | s -> s

(* The client for GitHub's OAuth endpoints: no credentials, no base URL. *)
let http = Gh.Client.make (Openapi_runner.Headers [])

(* The documentation's example (Github_oauth), compiled. *)
let sign_in () =
  let app = Github_oauth.client client_id in
  let* d = Oauth.device http app in
  match d with
  | Error e -> Lwt.return (Error e)
  | Ok d ->
      Printf.printf "Enter %s at %s\n%!" (O.user_code d) (O.verification_uri d);
      Oauth.poll ~sleep:Lwt_unix.sleep http app d

let login (r : A.Users.Get_authenticated_response.t) =
  match r with
  | Private_user u -> u.login
  | Public_user u -> u.login
  | Other _ -> "?"

let pp_oauth = O.pp_error

(* /user with the token's headers. *)
let whoami name (t : O.token) =
  rest
    (Gh.Client.make (Openapi_runner.Headers (O.headers t)))
    name
    (A.Users.get_authenticated ())
    login

let expect_refused name f =
  let* r = f () in
  match r with
  | Error (O.Refused { error; _ }) -> Lwt.return (ok name ("refused: " ^ error))
  | Error e -> Lwt.return (fail name pp_oauth e)
  | Ok _ -> Lwt.return (fail name Format.pp_print_string "accepted")

let times (t : O.token) =
  let at = function
    | Some t -> Openapi_runtime.date_time_to_string t
    | None -> "never"
  in
  Printf.sprintf "expires %s, refresh token %s (expires %s)" (at t.expires_at)
    (if t.refresh_token = None then "none" else "given")
    (at t.refresh_token_expires_at)

let device () =
  let* r = sign_in () in
  match r with
  | Error e ->
      fail "device flow" pp_oauth e;
      Lwt.return_none
  | Ok t ->
      ok "device flow" (times t);
      let* _ = whoami "users.get_authenticated (device token)" t in
      Lwt.return_some t

let refresh (t : O.token) =
  let app = Github_oauth.client client_id in
  let* r = Oauth.refresh http app t in
  match r with
  | Error e -> Lwt.return (fail "refresh, without the client secret" pp_oauth e)
  | Ok n ->
      ok "refresh, without the client secret" (times n);
      if n.refresh_token = t.refresh_token then
        fail "a new refresh token" Format.pp_print_string "the same one";
      let* _ = whoami "users.get_authenticated (refreshed token)" n in
      let* r =
        Gh.Runner.run
          (Gh.Client.make (Openapi_runner.Headers (O.headers t)))
          (A.Users.get_authenticated ())
      in
      (match r with
      | Error e ->
          ok "the old access token"
            (Format.asprintf "rejected: %a" Openapi_runner.pp_error e)
      | Ok _ -> fail "the old access token" Format.pp_print_string "still works");
      (* The provider, with the new token taken for expired. *)
      let saved = ref 0 in
      let on_refresh (_ : O.token) =
        incr saved;
        Lwt.return_unit
      in
      let refreshes = ref 0 in
      let log = function
        | Openapi_runner.Log.Request { url; attempt = 1; _ }
          when String.ends_with ~suffix:"/access_token" url ->
            incr refreshes
        | _ -> ()
      in
      let expired = { n with expires_at = Some (Ptime.v (0, 0L)) } in
      let credentials =
        Oauth.credentials ~on_refresh
          (Gh.Client.make ~log (Openapi_runner.Headers []))
          app expired
      in
      let user = Gh.Client.make ~credentials (Openapi_runner.Headers []) in
      let* _ =
        rest user "users.get_authenticated (provider, token due)"
          (A.Users.get_authenticated ())
          login
      in
      let* _ =
        rest user "users.get_authenticated (provider, again)"
          (A.Users.get_authenticated ())
          login
      in
      if !refreshes = 1 && !saved = 1 then
        ok "provider" "one refresh, one token saved"
      else
        fail "provider" Format.pp_print_string
          (Printf.sprintf "%d refreshes, %d tokens saved" !refreshes !saved);
      (* Last: GitHub may revoke the tokens that came from a refresh token
         used twice. *)
      expect_refused "the old refresh token" (fun () ->
          Oauth.refresh http app t)

let web secret =
  let app = Github_oauth.client ~client_secret:secret client_id in
  let show url =
    match Openapi_oauth2_loopback.open_browser url with
    | Ok () -> print_endline "Your browser shows GitHub's authorization page."
    | Error _ -> Printf.printf "Open in your browser:\n%s\n%!" url
  in
  let* r =
    Lwt_preemptive.detach
      (fun () -> Openapi_oauth2_loopback.authorize ~path:"/callback" ~show app)
      ()
  in
  match r with
  | Error e -> Lwt.return (fail "web flow: the redirect" pp_oauth e)
  | Ok (session, code) -> (
      ok "web flow: the redirect" "a code, with the session's state";
      let* r = Oauth.exchange http session code in
      match r with
      | Error e -> Lwt.return (fail "web flow: the exchange" pp_oauth e)
      | Ok t ->
          ok "web flow: the exchange" (times t);
          let* _ = whoami "users.get_authenticated (web token)" t in
          let* () =
            expect_refused "the code a second time" (fun () ->
                Oauth.exchange http session code)
          in
          Lwt.return_unit)

(* openapi-oauth2 sends the client secret with the device code request
   when the client has one (RFC 8628, 3.1), which GitHub does not
   document: a code, not used, shows that GitHub accepts it. *)
let device_with_secret secret =
  let app = Github_oauth.client ~client_secret:secret client_id in
  let* d = Oauth.device http app in
  match d with
  | Ok d ->
      Lwt.return
        (ok "device flow with the client secret"
           ("a code, " ^ O.user_code d ^ ", not to be entered"))
  | Error e -> Lwt.return (fail "device flow with the client secret" pp_oauth e)

let only_web = Sys.getenv_opt "ONLY" = Some "web"

let main () =
  let* () =
    if only_web then Lwt.return_unit
    else
      let* t = device () in
      match t with
      | Some t when t.refresh_token <> None -> refresh t
      | Some _ ->
          print_endline
            "(no refresh token: the app's user tokens do not expire)";
          Lwt.return_unit
      | None -> Lwt.return_unit
  in
  match client_secret with
  | Some s ->
      let* () = if only_web then Lwt.return_unit else device_with_secret s in
      web s
  | None ->
      print_endline "(no APP_CLIENT_SECRET: no web flow)";
      Lwt.return_unit

let () =
  Lwt_main.run (main ());
  summary ()
