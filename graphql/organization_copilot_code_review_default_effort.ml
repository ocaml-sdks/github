(** The object type [OrganizationCopilotCodeReviewDefaultEffort].

An organization's default Copilot code review effort. *)

open Graphql_select

type t = Types.organization_copilot_code_review_default_effort

(** The effort stored for the organization. Null if the organization inherits the default or has stored an effort that is not currently available. *)
let configured : (Types.copilot_code_review_effort_level option, t) Selection.t
    =
  Field.scalar "configured" "CopilotCodeReviewEffortLevel" Field.named
    Copilot_code_review_effort_level.jsont

(** Whether organization administrators can update the setting. *)
let editable : (bool, t) Selection.t =
  Field.scalar "editable" "Boolean" Field.(non_null named) Jsont.bool

(** The effort that repositories without their own setting use. When that effort is not currently available, this reports the fallback effort instead. *)
let effective : (Types.copilot_code_review_effort_level, t) Selection.t =
  Field.scalar "effective" "CopilotCodeReviewEffortLevel"
    Field.(non_null named)
    Copilot_code_review_effort_level.jsont

(** The effort the organization inherits when it does not configure one: the enterprise default when one applies, otherwise GitHub's default. *)
let github_default : (Types.copilot_code_review_effort_level, t) Selection.t =
  Field.scalar "githubDefault" "CopilotCodeReviewEffortLevel"
    Field.(non_null named)
    Copilot_code_review_effort_level.jsont

(** Whether the enterprise or the organization controls the setting. *)
let managed_by :
    (Types.organization_copilot_code_review_policy_manager, t) Selection.t =
  Field.scalar "managedBy" "OrganizationCopilotCodeReviewPolicyManager"
    Field.(non_null named)
    Organization_copilot_code_review_policy_manager.jsont
