(** The enum [SponsorsActivityPeriod].

The possible time periods for which Sponsors activities can be requested.

{ul
 {- [`DAY]: The previous calendar day.}
 {- [`WEEK]: The previous seven days.}
 {- [`MONTH]: The previous thirty days.}
 {- [`ALL]: Don't restrict the activity to any date range, include all activity.}} *)

type t = Types.sponsors_activity_period

let to_string : t -> string = function
  | `DAY -> "DAY"
  | `WEEK -> "WEEK"
  | `MONTH -> "MONTH"
  | `ALL -> "ALL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DAY" -> `DAY
  | "WEEK" -> `WEEK
  | "MONTH" -> `MONTH
  | "ALL" -> `ALL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorsActivityPeriod" ~dec:of_string ~enc:to_string
         Jsont.string))
