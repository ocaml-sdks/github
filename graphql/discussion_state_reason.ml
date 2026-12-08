(** The enum [DiscussionStateReason].

The possible state reasons of a discussion.

{ul
 {- [`RESOLVED]: The discussion has been resolved}
 {- [`OUTDATED]: The discussion is no longer relevant}
 {- [`DUPLICATE]: The discussion is a duplicate of another}
 {- [`REOPENED]: The discussion was reopened}} *)

type t = Types.discussion_state_reason

let to_string : t -> string = function
  | `RESOLVED -> "RESOLVED"
  | `OUTDATED -> "OUTDATED"
  | `DUPLICATE -> "DUPLICATE"
  | `REOPENED -> "REOPENED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "RESOLVED" -> `RESOLVED
  | "OUTDATED" -> `OUTDATED
  | "DUPLICATE" -> `DUPLICATE
  | "REOPENED" -> `REOPENED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscussionStateReason" ~dec:of_string ~enc:to_string
         Jsont.string))
