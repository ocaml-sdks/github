(** The object type [LockedEvent].

Represents a 'locked' event on a given issue or pull request. *)

open Graphql_select

type t = Types.locked_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the LockedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Reason that the conversation was locked (optional). *)
let lock_reason : (Types.lock_reason option, t) Selection.t =
  Field.scalar "lockReason" "LockReason" Field.named Lock_reason.jsont

(** Object that was locked. *)
let lockable (sel : ('a, Types.lockable) Selection.t) : ('a, t) Selection.t =
  Field.obj "lockable" "Lockable" Field.(non_null named) sel
