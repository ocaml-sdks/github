(** The object type [BaseRefChangedEvent].

Represents a 'base_ref_changed' event on a given issue or pull request. *)

open Graphql_select

type t = Types.base_ref_changed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the name of the base ref for the pull request after it was changed. *)
let current_ref_name : (string, t) Selection.t =
  Field.scalar "currentRefName" "String" Field.(non_null named) Jsont.string

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the BaseRefChangedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the name of the base ref for the pull request before it was changed. *)
let previous_ref_name : (string, t) Selection.t =
  Field.scalar "previousRefName" "String" Field.(non_null named) Jsont.string

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [BaseRefChangedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"BaseRefChangedEvent" sel ids
