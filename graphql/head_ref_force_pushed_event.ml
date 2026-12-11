(** The object type [HeadRefForcePushedEvent].

Represents a 'head_ref_force_pushed' event on a given pull request. *)

open Graphql_select

type t = Types.head_ref_force_pushed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the after commit SHA for the 'head_ref_force_pushed' event. *)
let after_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "afterCommit" "Commit" Field.named sel

(** Identifies the before commit SHA for the 'head_ref_force_pushed' event. *)
let before_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "beforeCommit" "Commit" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the HeadRefForcePushedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** Identifies the fully qualified ref name for the 'head_ref_force_pushed' event. *)
let ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t =
  Field.obj "ref" "Ref" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [HeadRefForcePushedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"HeadRefForcePushedEvent" sel ids
