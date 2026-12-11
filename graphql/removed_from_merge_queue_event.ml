(** The object type [RemovedFromMergeQueueEvent].

Represents a 'removed_from_merge_queue' event on a given pull request. *)

open Graphql_select

type t = Types.removed_from_merge_queue_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the before commit SHA for the 'removed_from_merge_queue' event. *)
let before_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "beforeCommit" "Commit" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The user who removed this Pull Request from the merge queue *)
let enqueuer (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "enqueuer" "User" Field.named sel

(** The Node ID of the RemovedFromMergeQueueEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The merge queue where this pull request was removed from. *)
let merge_queue (sel : ('a, Types.merge_queue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mergeQueue" "MergeQueue" Field.named sel

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.named sel

(** The reason this pull request was removed from the queue. *)
let reason : (string option, t) Selection.t =
  Field.scalar "reason" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [RemovedFromMergeQueueEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"RemovedFromMergeQueueEvent" sel ids
