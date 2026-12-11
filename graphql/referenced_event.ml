(** The object type [ReferencedEvent].

Represents a 'referenced' event on a given [ReferencedSubject]. *)

open Graphql_select

type t = Types.referenced_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the commit associated with the 'referenced' event. *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a option, t) Selection.t =
  Field.obj "commit" "Commit" Field.named sel

(** Identifies the repository associated with the 'referenced' event. *)
let commit_repository (sel : ('a, Types.repository) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "commitRepository" "Repository" Field.(non_null named) sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the ReferencedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Reference originated in a different repository. *)
let is_cross_repository : (bool, t) Selection.t =
  Field.scalar "isCrossRepository" "Boolean" Field.(non_null named) Jsont.bool

(** Checks if the commit message itself references the subject. Can be false in the case of a commit comment reference. *)
let is_direct_reference : (bool, t) Selection.t =
  Field.scalar "isDirectReference" "Boolean" Field.(non_null named) Jsont.bool

(** Object referenced by event. *)
let subject (sel : ('a, Types.referenced_subject) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subject" "ReferencedSubject" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [ReferencedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ReferencedEvent" sel ids
