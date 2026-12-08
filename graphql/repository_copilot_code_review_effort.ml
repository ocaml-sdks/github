(** The object type [RepositoryCopilotCodeReviewEffort].

A repository's Copilot code review effort. *)

open Graphql_select

type t = Types.repository_copilot_code_review_effort

(** The effort stored for the repository. Null if the repository inherits its effort or has stored an effort that is not currently available. *)
let configured : (Types.copilot_code_review_effort_level option, t) Selection.t
    =
  Field.scalar "configured" "CopilotCodeReviewEffortLevel" Field.named
    Copilot_code_review_effort_level.jsont

(** The effort reviews use when the requester and the pull request do not choose one. When that effort is not currently available, this reports the effort reviews would use without it. *)
let effective : (Types.copilot_code_review_effort_level, t) Selection.t =
  Field.scalar "effective" "CopilotCodeReviewEffortLevel"
    Field.(non_null named)
    Copilot_code_review_effort_level.jsont
