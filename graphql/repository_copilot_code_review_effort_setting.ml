(** The enum [RepositoryCopilotCodeReviewEffortSetting].

The Copilot code review effort to set for a repository. For more information, see {{:https://docs.github.com/en/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review#review-effort-level} Review effort level}.

{ul
 {- [`INHERIT]: Clear the repository's value so it inherits the effort from its organization, enterprise, or GitHub's default.}
 {- [`LITE]: Lower effort, faster review.}
 {- [`BALANCED]: Balanced effort and depth.}
 {- [`MAX]: Highest effort, deepest review.}
 {- [`ADAPTIVE]: Copilot picks the effort for each pull request.}} *)

type t = Types.repository_copilot_code_review_effort_setting

let to_string : t -> string = function
  | `INHERIT -> "INHERIT"
  | `LITE -> "LITE"
  | `BALANCED -> "BALANCED"
  | `MAX -> "MAX"
  | `ADAPTIVE -> "ADAPTIVE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INHERIT" -> `INHERIT
  | "LITE" -> `LITE
  | "BALANCED" -> `BALANCED
  | "MAX" -> `MAX
  | "ADAPTIVE" -> `ADAPTIVE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryCopilotCodeReviewEffortSetting" ~dec:of_string
         ~enc:to_string Jsont.string))
