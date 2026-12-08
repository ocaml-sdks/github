(** The enum [CopilotCodeReviewEffortLevel].

A Copilot code review effort level. For more information, see {{:https://docs.github.com/en/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review#review-effort-level} Review effort level}.

{ul
 {- [`LITE]: Lower effort, faster review.}
 {- [`BALANCED]: Balanced effort and depth.}
 {- [`MAX]: Highest effort, deepest review.}
 {- [`ADAPTIVE]: Copilot picks the effort for each pull request.}} *)

type t = Types.copilot_code_review_effort_level

let to_string : t -> string = function
  | `LITE -> "LITE"
  | `BALANCED -> "BALANCED"
  | `MAX -> "MAX"
  | `ADAPTIVE -> "ADAPTIVE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LITE" -> `LITE
  | "BALANCED" -> `BALANCED
  | "MAX" -> `MAX
  | "ADAPTIVE" -> `ADAPTIVE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CopilotCodeReviewEffortLevel" ~dec:of_string
         ~enc:to_string Jsont.string))
