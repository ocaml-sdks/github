(* GitHub's OAuth endpoints: the requests of the device flow and the
   authorization URL, on github.com and on a GitHub Enterprise Server,
   against a scripted runner. The flows themselves are tested in
   openapi-oauth2. *)
module O = Openapi_oauth2

module Runner = struct
  module Io = struct
    type 'a t = 'a

    let return x = x
    let bind x f = f x
    let map f x = f x
    let fail e = raise e
    let catch f h = try f () with e -> h e
  end

  type client = unit

  let answers = ref []

  let run () op =
    let base_url =
      Option.get
        (Openapi_runtime.request_base_url
           ~default:(Some "https://api.github.com") op)
    in
    let r =
      Openapi_runner.to_http ~base_url ~auth:(Openapi_runner.Headers []) op
    in
    Printf.printf "  > %s %s (Accept: %s)\n" r.meth r.url
      (List.assoc "Accept" r.headers);
    match !answers with
    | a :: rest ->
        answers := rest;
        Openapi_runner.of_http op ~status:200 a
    | [] -> failwith "no answer"
end

module Oauth =
  O.Make
    (Runner)
    (struct
      type t = unit

      let create () = ()
      let with_lock () f = f ()
      let protect f = f ()
    end)

let flows name app =
  Printf.printf "%s:\n" name;
  Runner.answers :=
    [
      {|{"device_code":"DEVICE","user_code":"WDJB-MJHT","verification_uri":"https://github.com/login/device","expires_in":900,"interval":5}|};
      {|{"access_token":"ghu_ACCESS","expires_in":28800,"refresh_token":"ghr_REFRESH","refresh_token_expires_in":15897600,"scope":"","token_type":"bearer"}|};
    ];
  (match Oauth.device () app with
  | Error e -> Format.printf "  %a@." O.pp_error e
  | Ok d -> (
      match Oauth.poll ~sleep:ignore () app d with
      | Ok t -> Printf.printf "  token %s\n" t.access_token
      | Error e -> Format.printf "  %a@." O.pp_error e));
  let counter = ref 0 in
  let random n =
    incr counter;
    String.make n (Char.chr (64 + !counter))
  in
  let url =
    O.url (O.start ~random ~redirect_uri:"http://127.0.0.1:4321/callback" app)
  in
  Printf.printf "  authorization page: %s\n"
    (List.hd (String.split_on_char '?' url))

let () =
  flows "github.com" (Github_oauth.client "Iv23liCLIENT");
  flows "GitHub Enterprise Server"
    (Github_oauth.client ~host:"github.example.com" ~client_secret:"SECRET"
       "Iv23liCLIENT")
