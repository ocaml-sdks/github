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

(** [lookup sel ids] is [sel] on the objects of type [TransferredEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"TransferredEvent" sel ids
