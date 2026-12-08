(** The enum [EnterpriseCopilotCodeReviewPolicyState].

The configured Copilot code review policy for an enterprise.

{ul
 {- [`ENABLED_FOR_ALL_ORGANIZATIONS]: Copilot code review is enabled for all organizations.}
 {- [`DISABLED_FOR_ALL_ORGANIZATIONS]: Copilot code review is disabled for all organizations.}
 {- [`CONFIGURED_BY_ORGANIZATION_ADMINS]: Organization administrators configure Copilot code review. Not supported for standalone enterprises.}} *)

type t = Types.enterprise_copilot_code_review_policy_state

let to_string : t -> string = function
  | `ENABLED_FOR_ALL_ORGANIZATIONS -> "ENABLED_FOR_ALL_ORGANIZATIONS"
  | `DISABLED_FOR_ALL_ORGANIZATIONS -> "DISABLED_FOR_ALL_ORGANIZATIONS"
  | `CONFIGURED_BY_ORGANIZATION_ADMINS -> "CONFIGURED_BY_ORGANIZATION_ADMINS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENABLED_FOR_ALL_ORGANIZATIONS" -> `ENABLED_FOR_ALL_ORGANIZATIONS
  | "DISABLED_FOR_ALL_ORGANIZATIONS" -> `DISABLED_FOR_ALL_ORGANIZATIONS
  | "CONFIGURED_BY_ORGANIZATION_ADMINS" -> `CONFIGURED_BY_ORGANIZATION_ADMINS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseCopilotCodeReviewPolicyState" ~dec:of_string
         ~enc:to_string Jsont.string))
