(** The enum [DiscussionState].

The possible states of a discussion.

{ul
 {- [`OPEN]: A discussion that is open}
 {- [`CLOSED]: A discussion that has been closed}} *)

type t = Types.discussion_state

let to_string : t -> string = function
  | `OPEN -> "OPEN"
  | `CLOSED -> "CLOSED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OPEN" -> `OPEN
  | "CLOSED" -> `CLOSED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscussionState" ~dec:of_string ~enc:to_string
         Jsont.string))
