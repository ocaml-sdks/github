type key = Mirage_crypto_pk.Rsa.priv

let key_of_pem pem =
  match X509.Private_key.decode_pem pem with
  | Ok (`RSA k) -> Ok k
  | Ok _ -> Error (`Msg "Github_app.key_of_pem: not an RSA key")
  | Error (`Msg m) -> Error (`Msg ("Github_app.key_of_pem: " ^ m))

let base64url s = Base64.encode_string ~pad:false ~alphabet:Base64.uri_safe_alphabet s

(* A JSON string. *)
let json_string s =
  let b = Buffer.create (String.length s + 2) in
  Buffer.add_char b '"';
  String.iter
    (function
      | '"' -> Buffer.add_string b "\\\""
      | '\\' -> Buffer.add_string b "\\\\"
      | c when Char.code c < 0x20 -> Buffer.add_string b (Printf.sprintf "\\u%04x" (Char.code c))
      | c -> Buffer.add_char b c)
    s;
  Buffer.add_char b '"';
  Buffer.contents b

(* RSA signing masks its computation with random numbers, against timing
   attacks. They come from a generator of our own that reads the system's
   entropy (getrandom, getentropy, BCryptGenRandom) each time, rather than
   from mirage-crypto's default generator: that one must be set up by the
   program, and setting it here could clash with the program's own choice
   (Eio's, for one). It holds no state, so domains can share it. *)
let generator = Mirage_crypto_rng.create (module Mirage_crypto_rng_unix.Getentropy)

let jwt ?now ~app key =
  let now = match now with Some t -> t | None -> Ptime_clock.now () in
  let t = Int64.of_float (Ptime.to_float_s now) in
  (* Issued a minute ago, against clock drift; GitHub refuses an expiry
     more than ten minutes ahead. *)
  let header = base64url {|{"alg":"RS256","typ":"JWT"}|} in
  let payload =
    base64url (Printf.sprintf {|{"iat":%Ld,"exp":%Ld,"iss":%s}|} (Int64.sub t 60L) (Int64.add t 540L) (json_string app))
  in
  let input = header ^ "." ^ payload in
  let signature =
    Mirage_crypto_pk.Rsa.PKCS1.sign ~mask:(`Yes_with generator) ~hash:`SHA256 ~key (`Message input)
  in
  input ^ "." ^ base64url signature

module type LOCK = sig
  type 'a io
  type t

  val create : unit -> t
  val with_lock : t -> (unit -> 'a io) -> 'a io
end

let authorization headers =
  List.find_map (fun (k, v) -> if String.lowercase_ascii k = "authorization" then Some v else None) headers

module Make (R : Openapi_runner.RUNNER) (L : LOCK with type 'a io := 'a R.Io.t) = struct
  let ( let* ) = R.Io.bind

  let run_as_app ?(now = Ptime_clock.now) client ~app key op =
    R.run client (Openapi_runtime.add_headers [ ("Authorization", "Bearer " ^ jwt ~now:(now ()) ~app key) ] op)

  type credentials = ?rejected:(string * string) list -> unit -> (string * string) list R.Io.t

  let installation ?(now = Ptime_clock.now) ?(margin = 300.) ?body client ~app key ~installation_id : credentials =
    let body = match body with Some b -> b | None -> Github_api.Apps.Create_installation_access_token_body.make () in
    let lock = L.create () in
    (* The token, and when it expires. *)
    let current = ref None in
    let headers token = [ ("Authorization", "Bearer " ^ token) ] in
    let usable rejected (token, expires) =
      Ptime.Span.to_float_s (Ptime.diff expires (now ())) > margin
      &&
      match rejected with
      | Some sent -> authorization sent <> Some ("Bearer " ^ token)
      | None -> true
    in
    let renew () =
      let* r =
        run_as_app ~now client ~app key (Github_api.Apps.create_installation_access_token ~installation_id ~body ())
      in
      match r with
      | Error e -> R.Io.fail (Openapi_runner.Error e)
      | Ok (t : Github_api.Installation_token.t) ->
          let expires =
            match Ptime.of_rfc3339 t.expires_at with
            | Ok (e, _, _) -> e
            | Error _ -> (
                (* GitHub always says; its tokens last an hour. *)
                match Ptime.add_span (now ()) (Ptime.Span.of_int_s 3600) with Some e -> e | None -> now ())
          in
          current := Some (t.token, expires);
          R.Io.return (headers t.token)
    in
    fun ?rejected () ->
      match !current with
      | Some ((token, _) as c) when usable rejected c -> R.Io.return (headers token)
      | _ ->
          (* One renewal at a time: the requests that wait find the token
             that the first one got. A failure leaves the lock as a
             result, and is raised once it is released: Eio's mutexes and
             Async's sequencers stop working when an exception crosses
             them. *)
          let* r =
            L.with_lock lock (fun () ->
                R.Io.catch
                  (fun () ->
                    match !current with
                    | Some ((token, _) as c) when usable rejected c -> R.Io.return (Ok (headers token))
                    | _ -> R.Io.map (fun h -> Ok h) (renew ()))
                  (fun e -> R.Io.return (Error e)))
          in
          match r with Ok h -> R.Io.return h | Error e -> R.Io.fail e
end
