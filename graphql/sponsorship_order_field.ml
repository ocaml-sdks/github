(** The enum [SponsorshipOrderField].

Properties by which sponsorship connections can be ordered.

{ul
 {- [`CREATED_AT]: Order sponsorship by creation time.}} *)

type t = Types.sponsorship_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorshipOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
