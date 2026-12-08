(** The enum [DiffSide].

The possible sides of a diff.

{ul
 {- [`LEFT]: The left side of the diff.}
 {- [`RIGHT]: The right side of the diff.}} *)

type t = Types.diff_side

let to_string : t -> string = function
  | `LEFT -> "LEFT"
  | `RIGHT -> "RIGHT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LEFT" -> `LEFT
  | "RIGHT" -> `RIGHT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiffSide" ~dec:of_string ~enc:to_string Jsont.string))
