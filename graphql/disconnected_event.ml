(** The object type [DisconnectedEvent].

Represents a 'disconnected' event on a given issue or pull request. *)

open Graphql_select

type t = Types.disconnected_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the DisconnectedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Reference originated in a different repository. *)
let is_cross_repository : (bool, t) Selection.t =
  Field.scalar "isCrossRepository" "Boolean" Field.(non_null named) Jsont.bool

(** Issue or pull request from which the issue was disconnected. *)
let source (sel : ('a, Types.referenced_subject) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "source" "ReferencedSubject" Field.(non_null named) sel

(** Issue or pull request which was disconnected. *)
let subject (sel : ('a, Types.referenced_subject) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subject" "ReferencedSubject" Field.(non_null named) sel
