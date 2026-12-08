(** The object type [OrganizationCopilotCodeReviewPolicy].

The organization's configured and effective Copilot code review policy. *)

open Graphql_select

type t = Types.organization_copilot_code_review_policy

(** The policy stored for the organization. Null if the organization has not configured a policy. *)
let configured_state :
    (Types.organization_copilot_code_review_policy_state option, t) Selection.t
    =
  Field.scalar "configuredState" "OrganizationCopilotCodeReviewPolicyState"
    Field.named Organization_copilot_code_review_policy_state.jsont

(** Whether organization administrators can update the policy. *)
let editable : (bool, t) Selection.t =
  Field.scalar "editable" "Boolean" Field.(non_null named) Jsont.bool

(** The policy that applies to the organization after enterprise policy is considered. *)
let effective_state :
    (Types.organization_copilot_code_review_policy_state, t) Selection.t =
  Field.scalar "effectiveState" "OrganizationCopilotCodeReviewPolicyState"
    Field.(non_null named)
    Organization_copilot_code_review_policy_state.jsont

(** Whether the enterprise or the organization controls the policy. *)
let managed_by :
    (Types.organization_copilot_code_review_policy_manager, t) Selection.t =
  Field.scalar "managedBy" "OrganizationCopilotCodeReviewPolicyManager"
    Field.(non_null named)
    Organization_copilot_code_review_policy_manager.jsont
