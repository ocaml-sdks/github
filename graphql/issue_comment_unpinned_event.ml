(** The object type [IssueCommentUnpinnedEvent].

Represents a 'issue_comment_unpinned' event on a given issue. *)

open Graphql_select

type t = Types.issue_comment_unpinned_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the IssueCommentUnpinnedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the issue comment associated with the 'issue_comment_unpinned' event. *)
let issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueComment" "IssueComment" Field.named sel
