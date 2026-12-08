(** The enum [CopilotCodeReviewSeverity].

The severity Copilot code review assigned to a review comment.

{ul
 {- [`LOW]: Low severity.}
 {- [`MEDIUM]: Medium severity.}
 {- [`HIGH]: High severity.}} *)

type t = Types.copilot_code_review_severity

let to_string : t -> string = function
  | `LOW -> "LOW"
  | `MEDIUM -> "MEDIUM"
  | `HIGH -> "HIGH"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LOW" -> `LOW
  | "MEDIUM" -> `MEDIUM
  | "HIGH" -> `HIGH
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CopilotCodeReviewSeverity" ~dec:of_string ~enc:to_string
         Jsont.string))
