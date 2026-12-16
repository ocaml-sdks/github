(* Signatures, with the test vector of GitHub's "Validating webhook
   deliveries", and payloads, from the examples of GitHub's description. *)

let secret = "It's a Secret to Everybody"
let body = "Hello, World!"

let () =
  print_endline "Signatures:";
  Printf.printf "  %s\n" (Github_webhooks.signature ~secret body);
  let check name signature =
    Printf.printf "  %s: %b\n" name
      (Github_webhooks.verify ~secret ~signature body)
  in
  check "GitHub's"
    "sha256=757107ea0eb2509fc211221cce984b8a37570b6d7586c22c46f4379c8b043e17";
  check "in upper case"
    "sha256=757107EA0EB2509FC211221CCE984B8A37570B6D7586C22C46F4379C8B043E17";
  check "one digit off"
    "sha256=757107ea0eb2509fc211221cce984b8a37570b6d7586c22c46f4379c8b043e18";
  check "truncated" "sha256=757107ea";
  check "without sha256="
    "757107ea0eb2509fc211221cce984b8a37570b6d7586c22c46f4379c8b043e17";
  check "empty" ""

(* The description, as generic JSON. *)
let spec =
  match
    Jsont_bytesrw.decode_string Jsont.json
      (In_channel.with_open_bin "../../gen/spec/api.github.com.json"
         In_channel.input_all)
  with
  | Ok j -> j
  | Error e -> failwith e

let rec get path (j : Jsont.json) =
  match (path, j) with
  | [], j -> j
  | k :: rest, Object (mems, _) -> (
      match Jsont.Json.find_mem k mems with
      | Some (_, v) -> get rest v
      | None -> failwith ("no member " ^ k))
  | k :: _, _ -> failwith ("not an object at " ^ k)

let to_string j =
  match Jsont_bytesrw.encode_string Jsont.json j with
  | Ok s -> s
  | Error e -> failwith e

let string_of = function
  | Jsont.String (s, _) -> s
  | _ -> failwith "not a string"

let show ?only ?content_type ~event name body =
  match
    match only with
    | None -> Github_webhooks.decode ~event ?content_type body
    | Some decoders ->
        Github_webhooks.decode_only decoders ~event ?content_type body
  with
  | Ok e ->
      Printf.printf "  %s: %s, %s%s\n" name
        (Github_webhooks.Event.event e)
        (Option.value (Github_webhooks.Event.action e) ~default:"no action")
        (match e with
        | Other _ | Check_run (Other _) | Issues (Other _) -> " (Other)"
        | _ -> "")
  | Error (Not_json m) -> Printf.printf "  %s: Error, not JSON: %s\n" name m
  | Error (Invalid { json; message }) ->
      Printf.printf "  %s: Error, the JSON kept (%s): %s\n" name
        (to_string json) message

let () =
  print_endline "The description's examples:";
  List.iter
    (fun (event, example) ->
      let json = get [ "components"; "examples"; example; "value" ] spec in
      show ~event example (to_string json);
      let form =
        string_of
          (get
             [
               "components";
               "examples";
               example ^ "-form-encoded";
               "value";
               "payload";
             ]
             spec)
      in
      (* The form of secret-scanning-alert-location-created holds YAML, not
         JSON: an error. *)
      let yaml =
        match
          Github_webhooks.payload
            ~content_type:"application/x-www-form-urlencoded" ("payload=" ^ form)
        with
        | Ok p -> not (String.starts_with ~prefix:"{" p)
        | Error _ -> false
      in
      let name =
        example
        ^
        if yaml then ", as a form (YAML, in the description)" else ", as a form"
      in
      show ~event
        ~content_type:"application/x-www-form-urlencoded; charset=utf-8" name
        ("payload=" ^ form))
    [
      ("check_run", "check-run-completed");
      ("check_run", "check-run-created");
      ("check_run", "check-run-requested-action");
      ("check_run", "check-run-rerequested");
      ("ping", "ping");
      ( "secret_scanning_alert_location",
        "secret-scanning-alert-location-created" );
    ]

let () =
  print_endline "Others:";
  let ping =
    to_string (get [ "components"; "examples"; "ping"; "value" ] spec)
  in
  show ~event:"something_new" "an unknown event" ping;
  show ~event:"check_run" "an unknown action" {|{"action":"teleported"}|};
  show ~event:"issues" "a known action, a payload that does not decode"
    {|{"action":"opened"}|};
  show ~event:"ping" "not JSON" "{";
  show ~event:"ping" ~content_type:"application/x-www-form-urlencoded"
    "a form without payload" "x=1";
  (* Form escapes: '+' is a space. *)
  match
    Github_webhooks.payload ~content_type:"application/x-www-form-urlencoded"
      "a=1&payload=%7B%22zen%22%3A%22a+b%22%7D"
  with
  | Ok p -> Printf.printf "  a form's payload: %s\n" p
  | Error e -> Printf.printf "  a form's payload: %s\n" e

let () =
  print_endline "Only check_run and issues:";
  let example e =
    to_string (get [ "components"; "examples"; e; "value" ] spec)
  in
  let only = Github_webhooks.Event.Decoder.[ check_run; issues ] in
  show ~only ~event:"check_run" "check-run-completed"
    (example "check-run-completed");
  show ~only ~event:"check_run"
    ~content_type:"application/x-www-form-urlencoded"
    "check-run-created, as a form"
    ("payload="
    ^ string_of
        (get
           [
             "components";
             "examples";
             "check-run-created-form-encoded";
             "value";
             "payload";
           ]
           spec));
  show ~only ~event:"ping" "ping, another event" (example "ping");
  show ~only ~event:"ping" "another event, not JSON" "{";
  show ~only ~event:"issues" "an unknown action" {|{"action":"teleported"}|};
  show ~only ~event:"issues" "a known action, a payload that does not decode"
    {|{"action":"opened"}|}

(* The example of Github_webhooks's documentation, compiled. *)
let _handle ~secret ~headers body =
  let header h = List.assoc_opt h headers in
  match (header "x-hub-signature-256", header "x-github-event") with
  | Some signature, Some event
    when Github_webhooks.verify ~secret ~signature body -> (
      match Github_webhooks.decode ~event body with
      | Ok (Issues (Opened p)) ->
          Printf.printf "#%d opened: %s\n" p.issue.number p.issue.title
      | Ok (Push p) -> Printf.printf "%s pushed to %s\n" p.pusher.name p.ref
      | Ok _ -> ()
      | Error e -> prerr_endline (Github_webhooks.Event.error_message e))
  | _ -> prerr_endline "Not from GitHub"
