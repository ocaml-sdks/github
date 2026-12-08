(** The enum [OrganizationCopilotCodeReviewPolicyManager].

The scope that controls an organization's Copilot code review policy.

{ul
 {- [`ENTERPRISE]: The enterprise policy controls the organization's policy.}
 {- [`ORGANIZATION]: Organization administrators control the policy.}} *)

type t = Types.organization_copilot_code_review_policy_manager

let to_string : t -> string = function
  | `ENTERPRISE -> "ENTERPRISE"
  | `ORGANIZATION -> "ORGANIZATION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENTERPRISE" -> `ENTERPRISE
  | "ORGANIZATION" -> `ORGANIZATION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationCopilotCodeReviewPolicyManager"
         ~dec:of_string ~enc:to_string Jsont.string))
