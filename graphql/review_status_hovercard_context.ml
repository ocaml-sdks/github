(** The object type [ReviewStatusHovercardContext].

A hovercard context with a message describing the current code review state of the pull request. *)

open Graphql_select

type t = Types.review_status_hovercard_context

(** A string describing this context *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** An octicon to accompany this context *)
let octicon : (string, t) Selection.t =
  Field.scalar "octicon" "String" Field.(non_null named) Jsont.string

(** The current status of the pull request with respect to code review. *)
let review_decision : (Types.pull_request_review_decision option, t) Selection.t
    =
  Field.scalar "reviewDecision" "PullRequestReviewDecision" Field.named
    Pull_request_review_decision.jsont
