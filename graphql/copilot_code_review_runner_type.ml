(** The enum [CopilotCodeReviewRunnerType].

The type of runner Copilot code review uses.

{ul
 {- [`STANDARD]: Standard GitHub-hosted runners.}
 {- [`LABELED]: Runners that match the configured labels or runner group.}} *)

type t = Types.copilot_code_review_runner_type

let to_string : t -> string = function
  | `STANDARD -> "STANDARD"
  | `LABELED -> "LABELED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "STANDARD" -> `STANDARD
  | "LABELED" -> `LABELED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CopilotCodeReviewRunnerType" ~dec:of_string
         ~enc:to_string Jsont.string))
