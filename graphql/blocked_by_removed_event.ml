(** The object type [BlockedByRemovedEvent].

Represents a 'blocked_by_removed' event on a given issue. *)

open Graphql_select

type t = Types.blocked_by_removed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** The blocking issue that was removed. *)
let blocking_issue (sel : ('a, Types.issue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "blockingIssue" "Issue" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the BlockedByRemovedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont
