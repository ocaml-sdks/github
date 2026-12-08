(** The object type [CopilotCodeReviewSource].

A validated source reported as contributing to a Copilot code review comment. *)

open Graphql_select

type t = Types.copilot_code_review_source

(** The kind of contributing source. *)
let kind : (Types.copilot_code_review_source_kind, t) Selection.t =
  Field.scalar "kind" "CopilotCodeReviewSourceKind"
    Field.(non_null named)
    Copilot_code_review_source_kind.jsont

(** The reported source name, or "custom instructions" for CUSTOM_INSTRUCTIONS. Copilot Dreaming's reviewer agent and checks skill are reported as one SKILL source named "Copilot dreaming". *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The validated repository-relative source path, if available. Commit OIDs are not exposed. *)
let path : (string option, t) Selection.t =
  Field.scalar "path" "String" Field.named Jsont.string
