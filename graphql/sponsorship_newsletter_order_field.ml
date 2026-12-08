(** The enum [SponsorshipNewsletterOrderField].

Properties by which sponsorship update connections can be ordered.

{ul
 {- [`CREATED_AT]: Order sponsorship newsletters by when they were created.}} *)

type t = Types.sponsorship_newsletter_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorshipNewsletterOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
