(** The enum [ContributionLevel].

Varying levels of contributions from none to many.

{ul
 {- [`NONE]: No contributions occurred.}
 {- [`FIRST_QUARTILE]: Lowest 25% of days of contributions.}
 {- [`SECOND_QUARTILE]: Second lowest 25% of days of contributions. More contributions than the first quartile.}
 {- [`THIRD_QUARTILE]: Second highest 25% of days of contributions. More contributions than second quartile, less than the fourth quartile.}
 {- [`FOURTH_QUARTILE]: Highest 25% of days of contributions. More contributions than the third quartile.}} *)

type t = Types.contribution_level

let to_string : t -> string = function
  | `NONE -> "NONE"
  | `FIRST_QUARTILE -> "FIRST_QUARTILE"
  | `SECOND_QUARTILE -> "SECOND_QUARTILE"
  | `THIRD_QUARTILE -> "THIRD_QUARTILE"
  | `FOURTH_QUARTILE -> "FOURTH_QUARTILE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NONE" -> `NONE
  | "FIRST_QUARTILE" -> `FIRST_QUARTILE
  | "SECOND_QUARTILE" -> `SECOND_QUARTILE
  | "THIRD_QUARTILE" -> `THIRD_QUARTILE
  | "FOURTH_QUARTILE" -> `FOURTH_QUARTILE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ContributionLevel" ~dec:of_string ~enc:to_string
         Jsont.string))
