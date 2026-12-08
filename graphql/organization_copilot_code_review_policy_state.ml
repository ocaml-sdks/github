(** The enum [OrganizationCopilotCodeReviewPolicyState].

The Copilot code review policy state for an organization.

{ul
 {- [`ENABLED]: Copilot code review is enabled.}
 {- [`DISABLED]: Copilot code review is disabled.}} *)

type t = Types.organization_copilot_code_review_policy_state

let to_string : t -> string = function
  | `ENABLED -> "ENABLED"
  | `DISABLED -> "DISABLED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENABLED" -> `ENABLED
  | "DISABLED" -> `DISABLED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationCopilotCodeReviewPolicyState" ~dec:of_string
         ~enc:to_string Jsont.string))
