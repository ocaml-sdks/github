(** The enum [CopilotCodeReviewRunnerConfiguredBy].

Which configuration an organization's Copilot code review runner values come from.

{ul
 {- [`CODE_REVIEW]: The organization has saved a Copilot code review runner configuration.}
 {- [`CODING_AGENT]: The values are inherited from the organization's Copilot coding agent runner configuration.}} *)

type t = Types.copilot_code_review_runner_configured_by

let to_string : t -> string = function
  | `CODE_REVIEW -> "CODE_REVIEW"
  | `CODING_AGENT -> "CODING_AGENT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CODE_REVIEW" -> `CODE_REVIEW
  | "CODING_AGENT" -> `CODING_AGENT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CopilotCodeReviewRunnerConfiguredBy" ~dec:of_string
         ~enc:to_string Jsont.string))
