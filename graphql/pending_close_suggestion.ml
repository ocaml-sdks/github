(** The object type [PendingCloseSuggestion].

A pending suggestion to close an issue. *)

open Graphql_select

type t = Types.pending_close_suggestion

(** The actor who suggested closing the issue. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** When the suggestion was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The issue or pull request the suggestion proposes marking this issue as a duplicate of. Only set when [stateReason] is [DUPLICATE]. *)
let duplicate_of (sel : ('a, Types.issue_or_pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "duplicateOf" "IssueOrPullRequest" Field.named sel

(** The Node ID of the PendingCloseSuggestion object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The rationale provided for suggesting this close. *)
let rationale : (string option, t) Selection.t =
  Field.scalar "rationale" "String" Field.named Jsont.string

(** The state reason the suggestion would apply when closing the issue. *)
let state_reason : (Types.issue_state_reason option, t) Selection.t =
  Field.scalar "stateReason" "IssueStateReason" Field.named
    Issue_state_reason.jsont

(** When the suggestion was last updated. *)
let updated_at : (Ptime.t option, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.named Scalar.date_time
