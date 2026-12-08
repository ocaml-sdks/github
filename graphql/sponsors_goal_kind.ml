(** The enum [SponsorsGoalKind].

The different kinds of goals a GitHub Sponsors member can have.

{ul
 {- [`TOTAL_SPONSORS_COUNT]: The goal is about reaching a certain number of sponsors.}
 {- [`MONTHLY_SPONSORSHIP_AMOUNT]: The goal is about getting a certain amount in USD from sponsorships each month.}} *)

type t = Types.sponsors_goal_kind

let to_string : t -> string = function
  | `TOTAL_SPONSORS_COUNT -> "TOTAL_SPONSORS_COUNT"
  | `MONTHLY_SPONSORSHIP_AMOUNT -> "MONTHLY_SPONSORSHIP_AMOUNT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TOTAL_SPONSORS_COUNT" -> `TOTAL_SPONSORS_COUNT
  | "MONTHLY_SPONSORSHIP_AMOUNT" -> `MONTHLY_SPONSORSHIP_AMOUNT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorsGoalKind" ~dec:of_string ~enc:to_string
         Jsont.string))
