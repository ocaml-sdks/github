(** The enum [SponsorAndLifetimeValueOrderField].

Properties by which sponsor and lifetime value connections can be ordered.

{ul
 {- [`SPONSOR_LOGIN]: Order results by the sponsor's login (username).}
 {- [`SPONSOR_RELEVANCE]: Order results by the sponsor's relevance to the viewer.}
 {- [`LIFETIME_VALUE]: Order results by how much money the sponsor has paid in total.}} *)

type t = Types.sponsor_and_lifetime_value_order_field

let to_string : t -> string = function
  | `SPONSOR_LOGIN -> "SPONSOR_LOGIN"
  | `SPONSOR_RELEVANCE -> "SPONSOR_RELEVANCE"
  | `LIFETIME_VALUE -> "LIFETIME_VALUE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SPONSOR_LOGIN" -> `SPONSOR_LOGIN
  | "SPONSOR_RELEVANCE" -> `SPONSOR_RELEVANCE
  | "LIFETIME_VALUE" -> `LIFETIME_VALUE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorAndLifetimeValueOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
