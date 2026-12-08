(** The enum [ProjectState].

State of the project; either 'open' or 'closed'

{ul
 {- [`OPEN]: The project is open.}
 {- [`CLOSED]: The project is closed.}} *)

type t = Types.project_state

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
      (Jsont.map ~kind:"ProjectState" ~dec:of_string ~enc:to_string Jsont.string))
