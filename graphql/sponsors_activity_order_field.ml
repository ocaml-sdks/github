(** The enum [SponsorsActivityOrderField].

Properties by which GitHub Sponsors activity connections can be ordered.

{ul
 {- [`TIMESTAMP]: Order activities by when they happened.}} *)

type t = Types.sponsors_activity_order_field

let to_string : t -> string = function
  | `TIMESTAMP -> "TIMESTAMP"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TIMESTAMP" -> `TIMESTAMP
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorsActivityOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
