(** The enum [OrganizationCopilotCodeReviewPolicyConflict].

Why an organization's Copilot code review policy was not updated.

{ul
 {- [`POLICY_MANAGED_BY_ENTERPRISE]: The enterprise policy controls the organization's policy.}} *)

type t = Types.organization_copilot_code_review_policy_conflict

let to_string : t -> string = function
  | `POLICY_MANAGED_BY_ENTERPRISE -> "POLICY_MANAGED_BY_ENTERPRISE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "POLICY_MANAGED_BY_ENTERPRISE" -> `POLICY_MANAGED_BY_ENTERPRISE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationCopilotCodeReviewPolicyConflict"
         ~dec:of_string ~enc:to_string Jsont.string))
