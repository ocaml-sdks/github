(** The object type [AutomaticBaseChangeSucceededEvent].

Represents a 'automatic_base_change_succeeded' event on a given pull request. *)

open Graphql_select

type t = Types.automatic_base_change_succeeded_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the AutomaticBaseChangeSucceededEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The new base for this PR *)
let new_base : (string, t) Selection.t =
  Field.scalar "newBase" "String" Field.(non_null named) Jsont.string

(** The old base for this PR *)
let old_base : (string, t) Selection.t =
  Field.scalar "oldBase" "String" Field.(non_null named) Jsont.string

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [AutomaticBaseChangeSucceededEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"AutomaticBaseChangeSucceededEvent" sel ids
