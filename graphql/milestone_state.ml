(** The enum [MilestoneState].

The possible states of a milestone.

{ul
 {- [`OPEN]: A milestone that is still open.}
 {- [`CLOSED]: A milestone that has been closed.}} *)

type t = Types.milestone_state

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
      (Jsont.map ~kind:"MilestoneState" ~dec:of_string ~enc:to_string
         Jsont.string))
