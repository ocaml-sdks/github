(** The object type [TransferredEvent].

Represents a 'transferred' event on a given issue or pull request. *)

open Graphql_select

type t = Types.transferred_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The repository this came from *)
let from_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "fromRepository" "Repository" Field.named sel

(** The Node ID of the TransferredEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the issue associated with the event. *)
let issue (sel : ('a, Types.issue) Selection.t) : ('a, t) Selection.t =
  Field.obj "issue" "Issue" Field.(non_null named) sel
