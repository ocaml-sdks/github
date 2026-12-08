(** The enum [TeamOrderField].

Properties by which team connections can be ordered.

{ul
 {- [`NAME]: Allows ordering a list of teams by name.}} *)

type t = Types.team_order_field

let to_string : t -> string = function `NAME -> "NAME" | `Unknown s -> s
let of_string : string -> t = function "NAME" -> `NAME | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
