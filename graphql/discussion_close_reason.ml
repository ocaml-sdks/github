(** The enum [DiscussionCloseReason].

The possible reasons for closing a discussion.

{ul
 {- [`RESOLVED]: The discussion has been resolved}
 {- [`OUTDATED]: The discussion is no longer relevant}
 {- [`DUPLICATE]: The discussion is a duplicate of another}} *)

type t = Types.discussion_close_reason

let to_string : t -> string = function
  | `RESOLVED -> "RESOLVED"
  | `OUTDATED -> "OUTDATED"
  | `DUPLICATE -> "DUPLICATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "RESOLVED" -> `RESOLVED
  | "OUTDATED" -> `OUTDATED
  | "DUPLICATE" -> `DUPLICATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscussionCloseReason" ~dec:of_string ~enc:to_string
         Jsont.string))
