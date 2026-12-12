(** Act as a GitHub App.

    A GitHub App authenticates as itself with a JSON Web Token (JWT) that
    it signs with its private key. With it, the app can manage itself and
    get an installation access token, which acts on the accounts and
    repositories where the app is installed. {!Make} gives a credentials
    provider that gets these tokens, keeps them and renews them, for the
    clients of [github-api-lwt], [github-api-eio] and [github-api-async].

    The JWT is signed with RS256 by a {e signer}, a function from the
    bytes to sign to their signature, which comes with the key:

    - natively, from openapi-jwt:
      {[
        let signer pem =
          Result.map
            (fun key data -> Lwt.return (Openapi_jwt.signer key data))
            (Openapi_jwt.key_of_pem pem)
      ]}
    - in JavaScript and WebAssembly, from openapi-jwt-webcrypto, which
      signs with WebCrypto:
      {[
        let signer pem =
          Lwt.map
            (Result.map Openapi_jwt_webcrypto.signer)
            (Openapi_jwt_webcrypto.key_of_pem pem)
      ]}

    Both read the key that GitHub gives for an app, in PEM, in PKCS#1
    ([BEGIN RSA PRIVATE KEY]) or PKCS#8 ([BEGIN PRIVATE KEY]), and give
    the same signatures. A signer may also call a key service, so that the
    program never holds the key. *)

(** {1 JWTs} *)

val jwt :
  ?now:Ptime.t ->
  app:string ->
  Openapi_oauth2.Jwt.signer ->
  (string, string) result
(** [jwt ~app signer] is a JWT for the app whose client ID (or, as a
    decimal number, app ID) is [app], signed by [signer], which needs no
    waiting, such as [Openapi_jwt.signer key]. It was issued a minute
    before [now], against clock drift, and expires nine minutes after:
    GitHub refuses one that lasts more than ten minutes. [now] is the
    system's time by default. Fails with the signer's error. {!Make}'s
    [jwt] takes a signer that must be waited for. *)

(** {1 Installation tokens} *)

(** A lock, for one renewal at a time. Each runner has one:

    - Lwt:
      {[module Lock = struct
          type t = Lwt_mutex.t
          let create = Lwt_mutex.create
          let with_lock = Lwt_mutex.with_lock
        end]}
    - Eio:
      {[module Lock = struct
          type t = Eio.Mutex.t
          let create = Eio.Mutex.create
          let with_lock = Eio.Mutex.use_ro
        end]}
    - Async:
      {[module Lock = struct
          type t = unit Async.Throttle.Sequencer.t
          let create () = Async.Throttle.Sequencer.create ~continue_on_error:true ()
          let with_lock = Async.Throttle.enqueue
        end]} *)
module type LOCK = sig
  type 'a io
  type t

  val create : unit -> t
  val with_lock : t -> (unit -> 'a io) -> 'a io
end

module Make
    (R : Openapi_runner.RUNNER)
    (_ : LOCK with type 'a io := 'a R.Io.t) : sig
  type signer = string -> (string, string) result R.Io.t
  (** A function that signs bytes with RS256 and the app's key, giving the
      signature's bytes, or an error: see the signers above. *)

  val jwt :
    ?now:(unit -> Ptime.t) ->
    app:string ->
    signer ->
    (string, string) result R.Io.t
  (** [jwt ~app signer] is {!Github_app.jwt}, signed by [signer], at the
      time of the clock [now]. *)

  val run_as_app :
    ?now:(unit -> Ptime.t) ->
    R.client ->
    app:string ->
    signer ->
    'a Openapi_runtime.op ->
    ('a, Openapi_runner.error) result R.Io.t
  (** [run_as_app client ~app signer op] runs [op] as the app itself, with
      a new JWT as its bearer token: to list the app's installations, for
      instance. The JWT replaces [client]'s credentials, unless they come
      from a credentials provider, whose headers would replace the JWT:
      use a client without one. When the signer fails, so does the call,
      with [Openapi_runner.Runtime] and the signer's message. *)

  type credentials =
    ?rejected:(string * string) list -> unit -> (string * string) list R.Io.t
  (** The runner's credentials provider. *)

  val installation :
    ?now:(unit -> Ptime.t) ->
    ?margin:float ->
    ?body:Github_api.Apps.Create_installation_access_token_body.t ->
    R.client ->
    app:string ->
    signer ->
    installation_id:int64 ->
    credentials
  (** [installation client ~app signer ~installation_id] gives the
      installation's access token as a bearer token. It gets the token
      with [client], as the app, and uses it until [margin] seconds (5
      minutes by default) before it expires, an hour after it was made.
      It gets a new one then, or when GitHub rejects it, and one at a
      time: requests that need it meanwhile wait for it. [body] limits
      the token to some repositories or permissions.

      [client] must be another client than the one that the provider
      serves, made apart from it (not with [Client.with_auth], which
      shares its pacing): a request of the client that the provider
      serves waits for the token in its turn, and the request for the
      token would wait for that turn. [client] has no credentials
      provider either. A client without credentials will do:
      [Client.make (Openapi_runner.Headers [])].

      When GitHub refuses a token, or the signer fails, the provider
      fails with [Openapi_runner.Error], and so does the request that
      wanted it. *)
end
