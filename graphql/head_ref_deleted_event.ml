(** The object type [HeadRefDeletedEvent].

Represents a 'head_ref_deleted' event on a given pull request. *)

open Graphql_select

type t = Types.head_ref_deleted_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the Ref associated with the [head_ref_deleted] event. *)
let head_ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "headRef" "Ref" Field.named sel

(** Identifies the name of the Ref associated with the [head_ref_deleted] event. *)
let head_ref_name : (string, t) Selection.t =
  Field.scalar "headRefName" "String" Field.(non_null named) Jsont.string

(** The Node ID of the HeadRefDeletedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [HeadRefDeletedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"HeadRefDeletedEvent" sel ids
