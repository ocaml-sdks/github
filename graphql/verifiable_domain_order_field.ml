(** The enum [VerifiableDomainOrderField].

Properties by which verifiable domain connections can be ordered.

{ul
 {- [`DOMAIN]: Order verifiable domains by the domain name.}
 {- [`CREATED_AT]: Order verifiable domains by their creation date.}} *)

type t = Types.verifiable_domain_order_field

let to_string : t -> string = function
  | `DOMAIN -> "DOMAIN"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DOMAIN" -> `DOMAIN
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"VerifiableDomainOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
