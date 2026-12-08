(** The enum [UserBlockDuration].

The possible durations that a user can be blocked for.

{ul
 {- [`ONE_DAY]: The user was blocked for 1 day}
 {- [`THREE_DAYS]: The user was blocked for 3 days}
 {- [`ONE_WEEK]: The user was blocked for 7 days}
 {- [`ONE_MONTH]: The user was blocked for 30 days}
 {- [`PERMANENT]: The user was blocked permanently}} *)

type t = Types.user_block_duration

let to_string : t -> string = function
  | `ONE_DAY -> "ONE_DAY"
  | `THREE_DAYS -> "THREE_DAYS"
  | `ONE_WEEK -> "ONE_WEEK"
  | `ONE_MONTH -> "ONE_MONTH"
  | `PERMANENT -> "PERMANENT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ONE_DAY" -> `ONE_DAY
  | "THREE_DAYS" -> `THREE_DAYS
  | "ONE_WEEK" -> `ONE_WEEK
  | "ONE_MONTH" -> `ONE_MONTH
  | "PERMANENT" -> `PERMANENT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"UserBlockDuration" ~dec:of_string ~enc:to_string
         Jsont.string))
