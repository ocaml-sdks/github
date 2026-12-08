(** The enum [SponsorOrderField].

Properties by which sponsor connections can be ordered.

{ul
 {- [`LOGIN]: Order sponsorable entities by login (username).}
 {- [`RELEVANCE]: Order sponsors by their relevance to the viewer.}} *)

type t = Types.sponsor_order_field

let to_string : t -> string = function
  | `LOGIN -> "LOGIN"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LOGIN" -> `LOGIN
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
