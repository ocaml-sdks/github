(** GitHub's webhooks: check that a delivery comes from GitHub, and read
    its event.

    GitHub sends each event to a webhook as a [POST] request. Its headers
    say which event it is ([X-GitHub-Event]) and sign the body
    ([X-Hub-Signature-256]) with the webhook's secret; the body is the
    event's payload, in JSON. A server checks the signature, then decodes
    the payload:

    {[
      let handle ~secret ~headers body =
        let header h = List.assoc_opt h headers in
        match (header "x-hub-signature-256", header "x-github-event") with
        | Some signature, Some event when Github_webhooks.verify ~secret ~signature body -> (
            match Github_webhooks.decode ~event body with
            | Ok (Issues (Opened p)) -> Printf.printf "#%d opened: %s\n" p.issue.number p.issue.title
            | Ok (Push p) -> Printf.printf "%s pushed to %s\n" p.pusher.name p.ref
            | Ok _ -> ()
            | Error e -> prerr_endline (Github_webhooks.Event.error_message e))
        | _ -> prerr_endline "Not from GitHub"
    ]}

    The payloads' types are those of {!Github_api}, such as
    {!Github_api.Webhook_issues_opened}. A program that handles a few
    events can name them with {!decode_only}: it is then smaller in
    JavaScript and WebAssembly, where unused code is left out. *)

module Event = Event

(** {1 Signatures} *)

val verify : secret:string -> signature:string -> string -> bool
(** [verify ~secret ~signature body] is whether [signature], the value of
    the [X-Hub-Signature-256] header, is GitHub's signature of [body], the
    request's body as received, with the webhook's secret: [sha256=]
    followed by its HMAC-SHA256 in hexadecimal. The comparison takes the
    same time whatever the signature, so that it reveals nothing of the
    right one. *)

val signature : secret:string -> string -> string
(** [signature ~secret body] is the signature that GitHub sends with
    [body]: to test a server. *)

(** {1 Payloads} *)

val decode :
  event:string ->
  ?content_type:string ->
  string ->
  (Event.t, Event.error) result
(** [decode ~event body] is the event [event], the value of the
    [X-GitHub-Event] header, with its payload [body]. A webhook set to send
    [application/x-www-form-urlencoded] sends the payload as the form's
    [payload] field: [content_type], the value of the [Content-Type]
    header, says so. *)

val decode_only :
  Event.decoder list ->
  event:string ->
  ?content_type:string ->
  string ->
  (Event.t, Event.error) result
(** [decode_only decoders ~event body] is [decode ~event body] for the
    events of [decoders], such as [Event.Decoder.[ issues; push ]]. Another
    event is [Other], with its payload. The program links only the codecs
    of these events' payloads, while {!decode} links them all. *)

val payload : ?content_type:string -> string -> (string, string) result
(** [payload body] is the JSON payload of [body]: [body] itself, or its
    [payload] field when [content_type] is
    [application/x-www-form-urlencoded]. *)
