(** The object type [CopilotCodeReviewParameters].

Request Copilot code review for new pull requests automatically if the author has access to Copilot code review and AI credits. *)

open Graphql_select

type t = Types.copilot_code_review_parameters

(** Copilot automatically reviews draft pull requests before they are marked as ready for review. *)
let review_draft_pull_requests : (bool, t) Selection.t =
  Field.scalar "reviewDraftPullRequests" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Copilot automatically reviews each new push to the pull request. *)
let review_on_push : (bool, t) Selection.t =
  Field.scalar "reviewOnPush" "Boolean" Field.(non_null named) Jsont.bool
