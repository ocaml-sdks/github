(** The enum [RepositoryInteractionLimitExpiry].

The length for a repository interaction limit to be enabled for.

{ul
 {- [`ONE_DAY]: The interaction limit will expire after 1 day.}
 {- [`THREE_DAYS]: The interaction limit will expire after 3 days.}
 {- [`ONE_WEEK]: The interaction limit will expire after 1 week.}
 {- [`ONE_MONTH]: The interaction limit will expire after 1 month.}
 {- [`SIX_MONTHS]: The interaction limit will expire after 6 months.}} *)

type t = Types.repository_interaction_limit_expiry

let to_string : t -> string = function
  | `ONE_DAY -> "ONE_DAY"
  | `THREE_DAYS -> "THREE_DAYS"
  | `ONE_WEEK -> "ONE_WEEK"
  | `ONE_MONTH -> "ONE_MONTH"
  | `SIX_MONTHS -> "SIX_MONTHS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ONE_DAY" -> `ONE_DAY
  | "THREE_DAYS" -> `THREE_DAYS
  | "ONE_WEEK" -> `ONE_WEEK
  | "ONE_MONTH" -> `ONE_MONTH
  | "SIX_MONTHS" -> `SIX_MONTHS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryInteractionLimitExpiry" ~dec:of_string
         ~enc:to_string Jsont.string))
