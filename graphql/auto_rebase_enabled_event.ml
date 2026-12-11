(** The object type [AutoRebaseEnabledEvent].

Represents a 'auto_rebase_enabled' event on a given pull request. *)

open Graphql_select

type t = Types.auto_rebase_enabled_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The user who enabled auto-merge (rebase) for this Pull Request *)
let enabler (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "enabler" "User" Field.named sel

(** The Node ID of the AutoRebaseEnabledEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [AutoRebaseEnabledEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"AutoRebaseEnabledEvent" sel ids
