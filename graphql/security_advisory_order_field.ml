(** The enum [SecurityAdvisoryOrderField].

Properties by which security advisory connections can be ordered.

{ul
 {- [`PUBLISHED_AT]: Order advisories by publication time}
 {- [`UPDATED_AT]: Order advisories by update time}
 {- [`EPSS_PERCENTAGE]: Order advisories by EPSS percentage}
 {- [`EPSS_PERCENTILE]: Order advisories by EPSS percentile}} *)

type t = Types.security_advisory_order_field

let to_string : t -> string = function
  | `PUBLISHED_AT -> "PUBLISHED_AT"
  | `UPDATED_AT -> "UPDATED_AT"
  | `EPSS_PERCENTAGE -> "EPSS_PERCENTAGE"
  | `EPSS_PERCENTILE -> "EPSS_PERCENTILE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PUBLISHED_AT" -> `PUBLISHED_AT
  | "UPDATED_AT" -> `UPDATED_AT
  | "EPSS_PERCENTAGE" -> `EPSS_PERCENTAGE
  | "EPSS_PERCENTILE" -> `EPSS_PERCENTILE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SecurityAdvisoryOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
