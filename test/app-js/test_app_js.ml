(* github-app in JavaScript: the JWT signed by WebCrypto, the same as
   openapi-jwt's natively (test/app), and the installation tokens'
   provider. *)
open Lwt.Syntax

let read file = In_channel.with_open_bin file In_channel.input_all

(* The WebCrypto signer of github_app.mli, word for word. *)
let signer pem =
  Lwt.map
    (Result.map Openapi_jwt_webcrypto.signer)
    (Openapi_jwt_webcrypto.key_of_pem pem)

(* A runner whose requests get a token, as GitHub would answer. *)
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

  type client = unit

  let issued = ref 0

  let with_ ?timeout:_ ?retry:_ ?headers:_ ?follow_redirects:_ ?base_url:_
      ?on_response:_ c =
    c

  let now () = 0.
  let sleep _ _ = Io.return ()

  let run () op =
    let r =
      Openapi_runner.to_http ~base_url:"https://api.github.com"
        ~auth:(Openapi_runner.Headers []) op
    in
    Printf.printf "  -> %s %s\n  %s\n%!" r.meth r.url
      (Option.value (List.assoc_opt "Authorization" r.headers) ~default:"");
    incr issued;
    Lwt.return
      (Openapi_runner.of_http op ~status:201
         (Printf.sprintf
            {|{"token":"ghs_%d","expires_at":"2026-12-08T01:00:00Z"}|} !issued))
end

module Lock = struct
  type t = Lwt_mutex.t

  let create = Lwt_mutex.create
  let with_lock = Lwt_mutex.with_lock
end

module App = Github_app.Make (Fake) (Lock)

(* 2026-12-08T00:00:00Z, as a float: wasm_of_ocaml's ints have 31 bits. *)
let t0 = Option.get (Ptime.of_float_s 1796688000.)

let main =
  let* sign = signer (read "../app/app-key.pem") in
  let sign = match sign with Ok s -> s | Error m -> failwith m in
  let* j = App.jwt ~now:(fun () -> t0) ~app:"Iv23li\"x" sign in
  print_endline
    (match j with Ok j -> "JWT: " ^ j | Error m -> "JWT: failed: " ^ m);
  let provider =
    App.installation
      ~now:(fun () -> t0)
      () ~app:"Iv23li" sign ~installation_id:42L
  in
  print_endline "First request: a token";
  let* h = provider () in
  List.iter (fun (k, v) -> Printf.printf "  %s: %s\n%!" k v) h;
  print_endline "The next request: the same token";
  let+ h = provider () in
  List.iter (fun (k, v) -> Printf.printf "  %s: %s\n%!" k v) h

(* The README's setting: github-api-lwt, with openapi-lwt's fetch
   backend, and a client whose tokens come from the provider. No request
   is sent. *)
module Lwt_app = Github_app.Make (Github_lwt.Runner) (Lock)

let readme sign =
  let tokens = Github_lwt.Client.make (Openapi_runner.Headers []) in
  let credentials =
    Lwt_app.installation tokens ~app:"Iv23li" sign ~installation_id:42L
  in
  ignore (Github_lwt.Client.make ~credentials (Openapi_runner.Headers []));
  print_endline "A github-api-lwt client with the provider: made"

let main =
  let* () = main in
  let+ sign = signer (read "../app/app-key.pem") in
  match sign with Ok s -> readme s | Error m -> print_endline m

let () =
  Lwt.on_failure main (fun e ->
      prerr_endline (Printexc.to_string e);
      exit 1)
