(** The enum [StarOrderField].

Properties by which star connections can be ordered.

{ul
 {- [`STARRED_AT]: Allows ordering a list of stars by when they were created.}} *)

type t = Types.star_order_field

let to_string : t -> string = function
  | `STARRED_AT -> "STARRED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "STARRED_AT" -> `STARRED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"StarOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
