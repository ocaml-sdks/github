(** Tokens that act for a GitHub user: user access tokens of a GitHub
    App, or of an OAuth app.

    GitHub's endpoints for [openapi-oauth2], which does the flows with
    any runner:

    {[
      module Lock = struct
        type t = Lwt_mutex.t
        let create = Lwt_mutex.create
        let with_lock = Lwt_mutex.with_lock
        let protect f = Lwt.no_cancel (f ())
      end

      module Oauth = Openapi_oauth2.Make (Github_lwt.Runner) (Lock)

      let sign_in () =
        let app = Github_oauth.client "Iv23liXXXXXXXXXXXXXX" in
        let http = Github_lwt.Client.make (Openapi_runner.Headers []) in
        let* d = Oauth.device http app in
        match d with
        | Error e -> Lwt.return (Error e)
        | Ok d ->
            Printf.printf "Enter %s at %s\n%!" (Openapi_oauth2.user_code d)
              (Openapi_oauth2.verification_uri d);
            Oauth.poll ~sleep:Lwt_unix.sleep http app d
    ]}

    The app's settings on GitHub decide what works:

    - The device flow must be enabled ("Enable Device Flow"). It needs no
      client secret, and the tokens it gives are refreshed without one.
    - The web flow needs the client secret, and a "Redirect URI" in the
      settings that matches the program's. For
      [Openapi_oauth2_loopback.authorize ~path:"/callback"], that is
      [http://127.0.0.1/callback]: GitHub ignores the port of a loopback
      address, which the system chooses.
    - A GitHub App's user tokens expire after 8 hours unless its settings
      say otherwise, and come with a refresh token that lasts 6 months.
      Each refresh gives a new refresh token, and the old one stops
      working, with the error [incorrect_client_credentials]: save each
      new token ([~on_refresh]).

    A GitHub App takes no scopes: the token has the app's permissions,
    limited to what the user can do. An OAuth app asks for scopes, such
    as [["repo"]]. *)

val client :
  ?host:string -> ?client_secret:string -> string -> Openapi_oauth2.client
(** [client client_id] is the app whose client ID is [client_id], such as
    a GitHub App's [Iv23li...] (not its app ID). [host] is [github.com] by
    default, or a GitHub Enterprise Server's host. *)
