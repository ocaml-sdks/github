(** The enum [SponsorsTierOrderField].

Properties by which Sponsors tiers connections can be ordered.

{ul
 {- [`CREATED_AT]: Order tiers by creation time.}
 {- [`MONTHLY_PRICE_IN_CENTS]: Order tiers by their monthly price in cents}} *)

type t = Types.sponsors_tier_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `MONTHLY_PRICE_IN_CENTS -> "MONTHLY_PRICE_IN_CENTS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "MONTHLY_PRICE_IN_CENTS" -> `MONTHLY_PRICE_IN_CENTS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorsTierOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
