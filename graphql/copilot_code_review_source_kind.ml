(** The enum [CopilotCodeReviewSourceKind].

The kind of source reported as contributing to a Copilot code review comment.

{ul
 {- [`CUSTOM_INSTRUCTIONS]: Custom instructions.}
 {- [`MCP]: An MCP server.}
 {- [`SKILL]: A skill.}} *)

type t = Types.copilot_code_review_source_kind

let to_string : t -> string = function
  | `CUSTOM_INSTRUCTIONS -> "CUSTOM_INSTRUCTIONS"
  | `MCP -> "MCP"
  | `SKILL -> "SKILL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CUSTOM_INSTRUCTIONS" -> `CUSTOM_INSTRUCTIONS
  | "MCP" -> `MCP
  | "SKILL" -> `SKILL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CopilotCodeReviewSourceKind" ~dec:of_string
         ~enc:to_string Jsont.string))
