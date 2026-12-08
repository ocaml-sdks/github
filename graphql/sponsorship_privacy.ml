(** The enum [SponsorshipPrivacy].

The privacy of a sponsorship

{ul
 {- [`PUBLIC]: Public}
 {- [`PRIVATE]: Private}} *)

type t = Types.sponsorship_privacy

let to_string : t -> string = function
  | `PUBLIC -> "PUBLIC"
  | `PRIVATE -> "PRIVATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PUBLIC" -> `PUBLIC
  | "PRIVATE" -> `PRIVATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorshipPrivacy" ~dec:of_string ~enc:to_string
         Jsont.string))
