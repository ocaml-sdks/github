(* GitHub Apps without network. The key is a throwaway, made for this
   test with [openssl genrsa -traditional 2048]. *)

open Lwt.Syntax

let read file = In_channel.with_open_bin file In_channel.input_all

(* The native signer of github_app.mli, word for word. *)
let signer pem =
  Result.map
    (fun key data -> Lwt.return (Openapi_jwt.signer key data))
    (Openapi_jwt.key_of_pem pem)

let key =
  match Openapi_jwt.key_of_pem (read "app-key.pem") with
  | Ok k -> k
  | Error m -> failwith m

let get = function Ok v -> v | Error m -> failwith m

(* The signer of the provider below, which fails when asked. *)
let signing_fails = ref false

let sign data =
  if !signing_fails then Lwt.return (Error "the key service is down")
  else get (signer (read "app-key.pem")) data

let time s = Option.get (Ptime.of_float_s s)

(* 2026-12-08T00:00:00Z *)
let t0 = 1796688000.

let b64url_decode s =
  match Base64.decode ~pad:false ~alphabet:Base64.uri_safe_alphabet s with
  | Ok s -> s
  | Error (`Msg m) -> failwith m

(* The key as mirage-crypto's, for its public key and for PKCS#8:
   Openapi_jwt.key is abstract. *)
let rsa =
  match X509.Private_key.decode_pem (read "app-key.pem") with
  | Ok (`RSA k) -> k
  | _ -> failwith "app-key.pem: not an RSA key"

let verify token =
  match String.split_on_char '.' token with
  | [ header; payload; signature ] ->
      Mirage_crypto_pk.Rsa.PKCS1.verify
        ~hashp:(function `SHA256 -> true | _ -> false)
        ~key:(Mirage_crypto_pk.Rsa.pub_of_priv rsa)
        ~signature:(b64url_decode signature)
        (`Message (header ^ "." ^ payload))
  | _ -> false

let keys () =
  print_endline "== Keys";
  (* The same key in PKCS#8. *)
  let pkcs8 = X509.Private_key.encode_pem (`RSA rsa) in
  Printf.printf "PKCS#8 header: %s\n"
    (List.hd (String.split_on_char '\n' pkcs8));
  (* RS256 signatures are deterministic: the same key signs the same JWT. *)
  let jwt k = Github_app.jwt ~now:(time t0) ~app:"app" (Openapi_jwt.signer k) in
  (match Openapi_jwt.key_of_pem pkcs8 with
  | Ok k -> Printf.printf "PKCS#8: same key: %b\n" (jwt k = jwt key)
  | Error m -> Printf.printf "PKCS#8: %s\n" m);
  let ed25519 =
    X509.Private_key.encode_pem
      (X509.Private_key.generate ~seed:"test" `ED25519)
  in
  (match signer ed25519 with
  | Ok _ -> print_endline "Ed25519: accepted"
  | Error m -> Printf.printf "Ed25519: %s\n" m);
  match signer "not a key" with
  | Ok _ -> print_endline "Garbage: accepted"
  | Error _ -> print_endline "Garbage: refused"

let jwt () =
  print_endline "== JWT";
  let token =
    get
      (Github_app.jwt ~now:(time t0) ~app:"Iv23li\"x" (Openapi_jwt.signer key))
  in
  (* The same as test/app-js's, which WebCrypto signs. *)
  Printf.printf "JWT: %s\n" token;
  match String.split_on_char '.' token with
  | [ header; payload; signature ] ->
      Printf.printf
        "header: %s\npayload: %s\nsignature: %d bytes\nverifies: %b\n"
        (b64url_decode header) (b64url_decode payload)
        (String.length (b64url_decode signature))
        (verify token);
      Printf.printf "no padding or URL-unsafe characters: %b\n"
        (String.for_all (fun c -> c <> '=' && c <> '+' && c <> '/') token);
      (* The payload of another app, with the same signature. *)
      let forged =
        String.concat "."
          [
            header;
            Base64.encode_string ~pad:false ~alphabet:Base64.uri_safe_alphabet
              {|{"iss":"other"}|};
            signature;
          ]
      in
      Printf.printf "forged payload verifies: %b\n" (verify forged);
      Printf.printf "same JWT for the same time: %b\n"
        (Ok token
        = Github_app.jwt ~now:(time t0) ~app:"Iv23li\"x"
            (Openapi_jwt.signer key))
  | _ -> print_endline "not three parts"

(* A runner whose requests go to [respond], which answers with a status
   and a body. *)
module Fake = struct
  module Io = struct
    type 'a t = 'a Lwt.t

    let return = Lwt.return
    let bind = Lwt.bind
    let map = Lwt.map
    let fail = Lwt.fail
    let catch = Lwt.catch

    let protect f ~finally =
      Lwt.finalize f (fun () ->
          finally ();
          Lwt.return_unit)
  end

  type client = {
    respond : Openapi_runner.http_request -> (int * string) Lwt.t;
  }

  let with_ ?timeout:_ ?retry:_ ?headers:_ ?follow_redirects:_ ?base_url:_
      ?on_response:_ c =
    c

  let now () = 0.
  let sleep _ _ = Io.return ()

  let run c op =
    let request =
      Openapi_runner.to_http ~base_url:"https://api.github.com"
        ~auth:(Openapi_runner.Headers []) op
    in
    let+ status, body = c.respond request in
    Openapi_runner.of_http op ~status body
end

(* A lock that, like Eio's mutexes and Async's sequencers, stops working
   once an exception has crossed it. *)
module Lock = struct
  type t = { mutex : Lwt_mutex.t; mutable broken : bool }

  let create () = { mutex = Lwt_mutex.create (); broken = false }

  let with_lock l f =
    if l.broken then Lwt.fail_with "lock broken"
    else
      Lwt_mutex.with_lock l.mutex (fun () ->
          Lwt.catch f (fun e ->
              l.broken <- true;
              Lwt.fail e))
end

module App = Github_app.Make (Fake) (Lock)

let now = ref t0
let iso s = Ptime.to_rfc3339 ~tz_offset_s:0 (time s)

(* The tokens that GitHub would give, numbered, each for an hour. *)
let issued = ref 0
let status = ref 201

(* Requests wait for this before they get their answer, when set. *)
let gate = ref None

let respond (r : Openapi_runner.http_request) =
  let auth = List.assoc_opt "Authorization" r.headers in
  let jwt_ok =
    match auth with
    | Some a when String.starts_with ~prefix:"Bearer " a ->
        verify (String.sub a 7 (String.length a - 7))
    | _ -> false
  in
  Printf.printf "  -> %s %s, signed JWT: %b, body: %s\n" r.meth r.url jwt_ok
    (Option.value r.body ~default:"");
  let* () = match !gate with Some p -> p | None -> Lwt.return_unit in
  if !status <> 201 then
    Lwt.return (!status, {|{"message":"A JSON web token could not be decoded"}|})
  else (
    incr issued;
    Lwt.return
      ( 201,
        Printf.sprintf {|{"token":"ghs_%d","expires_at":"%s"}|} !issued
          (iso (!now +. 3600.)) ))

let client = { Fake.respond }

let provider =
  App.installation
    ~now:(fun () -> time !now)
    client ~app:"Iv23li" sign ~installation_id:42L
    ~body:
      (Github_api.Apps.Create_installation_access_token_body.make
         ~repositories:[ "hello" ] ())

let show ?rejected label =
  Printf.printf "%s\n" label;
  Lwt.catch
    (fun () ->
      let+ headers = provider ?rejected () in
      List.iter (fun (k, v) -> Printf.printf "  %s: %s\n" k v) headers)
    (function
      | Openapi_runner.Error e ->
          Lwt.return (Format.printf "  failed: %a@." Openapi_runner.pp_error e)
      | e -> Lwt.fail e)

let tokens () =
  print_endline "== Installation tokens";
  let* () = show "First request: a token" in
  now := t0 +. 1000.;
  let* () = show "17 minutes later: the same token" in
  now := t0 +. 3299.;
  let* () = show "5 minutes and 1 second before it expires: the same token" in
  now := t0 +. 3301.;
  let* () = show "4 minutes and 59 seconds before: a new one" in
  let* () =
    show
      ~rejected:[ ("Authorization", "Bearer ghs_2") ]
      "GitHub rejects it: a new one"
  in
  let* () =
    show
      ~rejected:[ ("authorization", "Bearer ghs_2") ]
      "Another request that GitHub rejected it for: the new one"
  in
  (* Three requests at once, once the token is due. *)
  now := !now +. 3400.;
  let wait, go = Lwt.wait () in
  gate := Some wait;
  print_endline "Three requests at once, when the token is due: one renewal";
  let all =
    Lwt_list.map_p
      (fun i ->
        let+ h = provider () in
        (i, h))
      [ 1; 2; 3 ]
  in
  let* () = Lwt.pause () in
  Lwt.wakeup go ();
  gate := None;
  let* results = all in
  List.iter
    (fun (i, h) ->
      Printf.printf "  request %d: %s\n" i (List.assoc "Authorization" h))
    results;
  now := !now +. 3400.;
  status := 401;
  let* () = show "GitHub refuses the JWT: the provider fails" in
  status := 201;
  let* () = show "The next request tries again" in
  now := !now +. 3400.;
  signing_fails := true;
  let* () = show "The signer fails: the provider fails" in
  signing_fails := false;
  show "The next request tries again"

(* Make's JWT, with a signer to wait for: the same as Github_app.jwt's;
   and run_as_app, whose signer fails. *)
let app () =
  print_endline "== As the app";
  let* j = App.jwt ~now:(fun () -> time t0) ~app:"Iv23li" sign in
  Printf.printf "Make's JWT is Github_app.jwt's: %b\n"
    (j = Github_app.jwt ~now:(time t0) ~app:"Iv23li" (Openapi_jwt.signer key));
  signing_fails := true;
  let+ r =
    App.run_as_app client ~app:"Iv23li" sign
      (Github_api.Apps.get_authenticated ())
  in
  signing_fails := false;
  match r with
  | Ok _ -> print_endline "run_as_app with a failing signer: ok?!"
  | Error e ->
      Format.printf "run_as_app with a failing signer: %a@."
        Openapi_runner.pp_error e

let () =
  keys ();
  jwt ();
  Lwt_main.run
    (let* () = tokens () in
     app ())
