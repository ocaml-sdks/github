(** The enum [SponsorableOrderField].

Properties by which sponsorable connections can be ordered.

{ul
 {- [`LOGIN]: Order sponsorable entities by login (username).}} *)

type t = Types.sponsorable_order_field

let to_string : t -> string = function `LOGIN -> "LOGIN" | `Unknown s -> s
let of_string : string -> t = function "LOGIN" -> `LOGIN | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorableOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
