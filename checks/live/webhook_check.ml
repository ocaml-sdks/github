(* A repository webhook, delivered for real: a local server, reached
   through a tunnel, receives GitHub's requests, checks their signatures
   on the bytes received and decodes them. The hook is made with a random
   secret, gets ping, then issue events in JSON, then in a form, and is
   deleted. The issue it makes stays, closed.

   cloudflared tunnel --url http://localhost:8080   (prints the URL)
   GITHUB_TOKEN=... CHECK_REPO=owner/repo WEBHOOK_URL=https://....trycloudflare.com \
     dune exec ./checks/live/webhook_check.exe *)
open Common
module A = Github_api
open Lwt.Syntax

let owner, repo = repository ()
let url = env "WEBHOOK_URL"
let _ = env "GITHUB_TOKEN"
let client = Gh.Client.from_env ~log ()
let stamp = Printf.sprintf "%.0f" (Unix.time ())

let secret =
  let b =
    In_channel.with_open_bin "/dev/urandom" (fun ic ->
        really_input_string ic 16)
  in
  String.concat ""
    (List.init 16 (fun i -> Printf.sprintf "%02x" (Char.code b.[i])))

(* The deliveries received: their event, and whether all went well. *)
let deliveries = ref 0
let received = Lwt_condition.create ()

let callback (req : Httpd_lwt.request) =
  let* body = Httpd_lwt.Body.to_string ~max:25_000_000 req.body in
  let body = Result.value body ~default:"" in
  let header name =
    List.find_map
      (fun (n, v) -> if String.lowercase_ascii n = name then Some v else None)
      req.headers
  in
  let event = Option.value (header "x-github-event") ~default:"?" in
  let content_type = header "content-type" in
  let signed =
    match header "x-hub-signature-256" with
    | Some signature -> Github_webhooks.verify ~secret ~signature body
    | None -> false
  in
  let name =
    Printf.sprintf "delivery %s (%s)" event
      (Option.value content_type ~default:"no content type")
  in
  (if not signed then
     fail name Format.pp_print_string "the signature does not match"
   else
     match Github_webhooks.decode ~event ?content_type body with
     | Ok (Other _ as e)
     | Ok (Issues (Other _) as e)
     | Ok (Issue_comment (Other _) as e) ->
         fail name Format.pp_print_string
           (Printf.sprintf "Other (%s)"
              (Option.value
                 (Github_webhooks.Event.action e)
                 ~default:"no action"))
     | Ok e ->
         ok name
           (Printf.sprintf "signature ok, decoded: %s, %s"
              (Github_webhooks.Event.event e)
              (Option.value
                 (Github_webhooks.Event.action e)
                 ~default:"no action"))
     | Error e ->
         fail name Format.pp_print_string
           (Github_webhooks.Event.error_message e));
  incr deliveries;
  Lwt_condition.broadcast received ();
  Lwt.return (Httpd_lwt.response 200 (String "ok"))

(* Waits until [n] deliveries have come, for at most [seconds]. *)
let wait n seconds =
  let rec loop () =
    if !deliveries >= n then Lwt.return_unit
    else Lwt_condition.wait received >>= loop
  and ( >>= ) = Lwt.bind in
  Lwt.pick
    [
      loop ();
      (let+ () = Lwt_unix.sleep seconds in
       if !deliveries < n then
         fail "deliveries" Format.pp_print_string
           (Printf.sprintf "%d of %d after %gs" !deliveries n seconds));
    ]

let set_state number state =
  rest client
    (Printf.sprintf "issues.update (%s)"
       (match state with
       | A.Issues.Update_body_state.Open -> "reopen"
       | _ -> "close"))
    (A.Issues.update ~owner ~repo ~issue_number:number
       ~body:(A.Issues.Update_body.make ~state ())
       ())
    (fun _ -> "done")

let main () =
  let server = Httpd_lwt.create callback in
  let sock = Lwt_unix.socket ~cloexec:true Unix.PF_INET Unix.SOCK_STREAM 0 in
  Lwt_unix.setsockopt sock Unix.SO_REUSEADDR true;
  let* () =
    Lwt_unix.bind sock (Unix.ADDR_INET (Unix.inet_addr_loopback, 8080))
  in
  Lwt_unix.listen sock 128;
  Lwt.async (fun () -> Httpd_lwt.listen server sock);
  let* hook =
    rest client "repos.create_webhook"
      (A.Repos.create_webhook ~owner ~repo
         ~body:
           (A.Repos.Create_webhook_body.make ~name:"web"
              ~config:
                (A.Repos.Create_webhook_body_config.make ~url
                   ~content_type:"json" ~secret ())
              ~events:[ "issues"; "issue_comment" ]
              ~active:true ())
         ())
      (fun (h : A.Hook.t) -> Printf.sprintf "hook %Ld" h.id)
  in
  match hook with
  | None -> Lwt.return_unit
  | Some h ->
      let* () = wait 1 30. in
      let* issue =
        rest client "issues.create"
          (A.Issues.create ~owner ~repo
             ~body:
               (A.Issues.Create_body.make
                  ~title:("SDK webhook check " ^ stamp)
                  ~body:"Made and closed by github-api's webhook check." ())
             ())
          (fun (i : A.Issue.t) -> Printf.sprintf "#%d" i.number)
      in
      let* () =
        match issue with
        | None -> Lwt.return_unit
        | Some i ->
            let* _ =
              rest client "issues.create_comment"
                (A.Issues.create_comment ~owner ~repo ~issue_number:i.number
                   ~body:
                     (A.Issues.Create_comment_body.make ~body:"A comment." ())
                   ())
                (fun _ -> "done")
            in
            let* _ = set_state i.number Closed in
            let* () = wait 4 60. in
            let* _ =
              rest client "repos.update_webhook_config_for_repo (form)"
                (A.Repos.update_webhook_config_for_repo ~owner ~repo
                   ~hook_id:h.id
                   ~body:
                     (A.Repos.Update_webhook_config_for_repo_body.make ~url
                        ~content_type:"form" ~secret ())
                   ())
                (fun _ -> "done")
            in
            let* _ = set_state i.number Open in
            let* _ = set_state i.number Closed in
            wait 6 60.
      in
      let+ _ =
        rest client "repos.delete_webhook"
          (A.Repos.delete_webhook ~owner ~repo ~hook_id:h.id ()) (fun () ->
            "deleted")
      in
      ()

let () =
  Lwt_main.run (main ());
  Printf.printf "%d deliveries received\n" !deliveries;
  summary ()
