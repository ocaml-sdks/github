(** The enum [SponsorshipPaymentSource].

How payment was made for funding a GitHub Sponsors sponsorship.

{ul
 {- [`GITHUB]: Payment was made through GitHub.}
 {- [`PATREON]: Payment was made through Patreon.}} *)

type t = Types.sponsorship_payment_source

let to_string : t -> string = function
  | `GITHUB -> "GITHUB"
  | `PATREON -> "PATREON"
  | `Unknown s -> s

let of_string : string -> t = function
  | "GITHUB" -> `GITHUB
  | "PATREON" -> `PATREON
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorshipPaymentSource" ~dec:of_string ~enc:to_string
         Jsont.string))
