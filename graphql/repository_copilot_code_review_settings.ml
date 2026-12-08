(** The object type [RepositoryCopilotCodeReviewSettings].

A repository's Copilot code review settings. These settings tune reviews; they do not enable Copilot code review. *)

open Graphql_select

type t = Types.repository_copilot_code_review_settings

(** The review efforts that can currently be set for this repository, in display order. *)
let available_review_efforts :
    (Types.copilot_code_review_effort_level list, t) Selection.t =
  Field.scalar "availableReviewEfforts" "CopilotCodeReviewEffortLevel"
    Field.(non_null (list (non_null named)))
    Copilot_code_review_effort_level.jsont

(** Whether reviews can use public repository search. *)
let cross_repo_context_enabled : (bool, t) Selection.t =
  Field.scalar "crossRepoContextEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether reviews use the repository's custom instructions. *)
let custom_instructions_enabled : (bool, t) Selection.t =
  Field.scalar "customInstructionsEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether reviews can use MCP servers. *)
let mcp_enabled : (bool, t) Selection.t =
  Field.scalar "mcpEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** The repository's review effort. *)
let review_effort
    (sel : ('a, Types.repository_copilot_code_review_effort) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "reviewEffort" "RepositoryCopilotCodeReviewEffort"
    Field.(non_null named)
    sel

(** Which review comment severities Copilot code review leaves out. *)
let severity_filter : (Types.copilot_code_review_severity_filter, t) Selection.t
    =
  Field.scalar "severityFilter" "CopilotCodeReviewSeverityFilter"
    Field.(non_null named)
    Copilot_code_review_severity_filter.jsont
