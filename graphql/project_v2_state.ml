(** The enum [ProjectV2State].

The possible states of a project v2.

{ul
 {- [`OPEN]: A project v2 that is still open}
 {- [`CLOSED]: A project v2 that has been closed}} *)

type t = Types.project_v2_state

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
      (Jsont.map ~kind:"ProjectV2State" ~dec:of_string ~enc:to_string
         Jsont.string))
