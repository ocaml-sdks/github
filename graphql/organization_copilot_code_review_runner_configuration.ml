(** The object type [OrganizationCopilotCodeReviewRunnerConfiguration].

The effective runner configuration that Copilot code review uses for an organization. *)

open Graphql_select

type t = Types.organization_copilot_code_review_runner_configuration

(** Whether repositories can use their own runner configuration. *)
let allow_repository_customization : (bool, t) Selection.t =
  Field.scalar "allowRepositoryCustomization" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Which configuration the values come from. CODING_AGENT means they are inherited from the organization's Copilot coding agent runner configuration. *)
let configured_by :
    (Types.copilot_code_review_runner_configured_by, t) Selection.t =
  Field.scalar "configuredBy" "CopilotCodeReviewRunnerConfiguredBy"
    Field.(non_null named)
    Copilot_code_review_runner_configured_by.jsont

(** The runner group used for a labeled runner, if any. *)
let runner_group_name : (string option, t) Selection.t =
  Field.scalar "runnerGroupName" "String" Field.named Jsont.string

(** The runner labels used for a labeled runner. *)
let runner_labels : (string list, t) Selection.t =
  Field.scalar "runnerLabels" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The type of runner. *)
let runner_type : (Types.copilot_code_review_runner_type, t) Selection.t =
  Field.scalar "runnerType" "CopilotCodeReviewRunnerType"
    Field.(non_null named)
    Copilot_code_review_runner_type.jsont
