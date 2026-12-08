(** The enum [LockReason].

The possible reasons that an issue or pull request was locked.

{ul
 {- [`OFF_TOPIC]: The issue or pull request was locked because the conversation was off-topic.}
 {- [`TOO_HEATED]: The issue or pull request was locked because the conversation was too heated.}
 {- [`RESOLVED]: The issue or pull request was locked because the conversation was resolved.}
 {- [`SPAM]: The issue or pull request was locked because the conversation was spam.}} *)

type t = Types.lock_reason

let to_string : t -> string = function
  | `OFF_TOPIC -> "OFF_TOPIC"
  | `TOO_HEATED -> "TOO_HEATED"
  | `RESOLVED -> "RESOLVED"
  | `SPAM -> "SPAM"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OFF_TOPIC" -> `OFF_TOPIC
  | "TOO_HEATED" -> `TOO_HEATED
  | "RESOLVED" -> `RESOLVED
  | "SPAM" -> `SPAM
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"LockReason" ~dec:of_string ~enc:to_string Jsont.string))
