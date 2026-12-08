(** The enum [CopilotCodeReviewSeverityFilter].

Which review comment severities Copilot code review leaves out.

{ul
 {- [`NO_FILTER]: Keep every comment.}
 {- [`LOW]: Leave out low-severity comments.}
 {- [`LOW_AND_MEDIUM]: Leave out low- and medium-severity comments.}} *)

type t = Types.copilot_code_review_severity_filter

let to_string : t -> string = function
  | `NO_FILTER -> "NO_FILTER"
  | `LOW -> "LOW"
  | `LOW_AND_MEDIUM -> "LOW_AND_MEDIUM"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NO_FILTER" -> `NO_FILTER
  | "LOW" -> `LOW
  | "LOW_AND_MEDIUM" -> `LOW_AND_MEDIUM
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CopilotCodeReviewSeverityFilter" ~dec:of_string
         ~enc:to_string Jsont.string))
