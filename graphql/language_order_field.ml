(** The enum [LanguageOrderField].

Properties by which language connections can be ordered.

{ul
 {- [`SIZE]: Order languages by the size of all files containing the language}} *)

type t = Types.language_order_field

let to_string : t -> string = function `SIZE -> "SIZE" | `Unknown s -> s
let of_string : string -> t = function "SIZE" -> `SIZE | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"LanguageOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
