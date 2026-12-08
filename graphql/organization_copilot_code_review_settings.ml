(** The object type [OrganizationCopilotCodeReviewSettings].

An organization's Copilot code review settings. *)

open Graphql_select

type t = Types.organization_copilot_code_review_settings

(** The review efforts that can currently be set for this organization, in display order. *)
let available_review_efforts :
    (Types.copilot_code_review_effort_level list, t) Selection.t =
  Field.scalar "availableReviewEfforts" "CopilotCodeReviewEffortLevel"
    Field.(non_null (list (non_null named)))
    Copilot_code_review_effort_level.jsont

(** The default review effort for repositories that do not choose their own. *)
let default_review_effort
    (sel :
      ('a, Types.organization_copilot_code_review_default_effort) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "defaultReviewEffort" "OrganizationCopilotCodeReviewDefaultEffort"
    Field.(non_null named)
    sel
