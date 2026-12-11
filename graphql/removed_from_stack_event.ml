(** The object type [RemovedFromStackEvent].

Represents a 'removed_from_stack' event on a given pull request. *)

open Graphql_select

type t = Types.removed_from_stack_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the RemovedFromStackEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Pull request removed from the stack. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.named sel

(** Database ID of the stack. *)
let stack_id : (int64 option, t) Selection.t =
  Field.scalar "stackId" "BigInt" Field.named Scalar.big_int

(** Number of the stack in its repository. *)
let stack_number : (int option, t) Selection.t =
  Field.scalar "stackNumber" "Int" Field.named Scalar.small_int

(** [lookup sel ids] is [sel] on the objects of type [RemovedFromStackEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"RemovedFromStackEvent" sel ids
