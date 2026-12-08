(** The enum [SponsorsActivityAction].

The possible actions that GitHub Sponsors activities can represent.

{ul
 {- [`NEW_SPONSORSHIP]: The activity was starting a sponsorship.}
 {- [`CANCELLED_SPONSORSHIP]: The activity was cancelling a sponsorship.}
 {- [`TIER_CHANGE]: The activity was changing the sponsorship tier, either directly by the sponsor or by a scheduled/pending change.}
 {- [`REFUND]: The activity was funds being refunded to the sponsor or GitHub.}
 {- [`PENDING_CHANGE]: The activity was scheduling a downgrade or cancellation.}
 {- [`SPONSOR_MATCH_DISABLED]: The activity was disabling matching for a previously matched sponsorship.}} *)

type t = Types.sponsors_activity_action

let to_string : t -> string = function
  | `NEW_SPONSORSHIP -> "NEW_SPONSORSHIP"
  | `CANCELLED_SPONSORSHIP -> "CANCELLED_SPONSORSHIP"
  | `TIER_CHANGE -> "TIER_CHANGE"
  | `REFUND -> "REFUND"
  | `PENDING_CHANGE -> "PENDING_CHANGE"
  | `SPONSOR_MATCH_DISABLED -> "SPONSOR_MATCH_DISABLED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NEW_SPONSORSHIP" -> `NEW_SPONSORSHIP
  | "CANCELLED_SPONSORSHIP" -> `CANCELLED_SPONSORSHIP
  | "TIER_CHANGE" -> `TIER_CHANGE
  | "REFUND" -> `REFUND
  | "PENDING_CHANGE" -> `PENDING_CHANGE
  | "SPONSOR_MATCH_DISABLED" -> `SPONSOR_MATCH_DISABLED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorsActivityAction" ~dec:of_string ~enc:to_string
         Jsont.string))
