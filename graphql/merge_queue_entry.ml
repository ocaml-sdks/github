(** The object type [MergeQueueEntry].

Entries in a MergeQueue *)

open Graphql_select

type t = Types.merge_queue_entry

(** The base commit for this entry *)
let base_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "baseCommit" "Commit" Field.named sel

(** The date and time this entry was added to the merge queue *)
let enqueued_at : (Ptime.t, t) Selection.t =
  Field.scalar "enqueuedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor that enqueued this entry *)
let enqueuer (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "enqueuer" "Actor" Field.(non_null named) sel

(** The estimated time in seconds until this entry will be merged *)
let estimated_time_to_merge : (int option, t) Selection.t =
  Field.scalar "estimatedTimeToMerge" "Int" Field.named Scalar.small_int

(** The head commit for this entry *)
let head_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "headCommit" "Commit" Field.named sel

(** The Node ID of the MergeQueueEntry object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether this pull request should jump the queue *)
let jump : (bool, t) Selection.t =
  Field.scalar "jump" "Boolean" Field.(non_null named) Jsont.bool

(** The merge queue that this entry belongs to *)
let merge_queue (sel : ('a, Types.merge_queue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mergeQueue" "MergeQueue" Field.named sel

(** The position of this entry in the queue *)
let position : (int, t) Selection.t =
  Field.scalar "position" "Int" Field.(non_null named) Scalar.small_int

(** The pull request that will be added to a merge group *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.named sel

(** Does this pull request need to be deployed on its own *)
let solo : (bool, t) Selection.t =
  Field.scalar "solo" "Boolean" Field.(non_null named) Jsont.bool

(** The state of this entry in the queue *)
let state : (Types.merge_queue_entry_state, t) Selection.t =
  Field.scalar "state" "MergeQueueEntryState"
    Field.(non_null named)
    Merge_queue_entry_state.jsont

(** [lookup sel ids] is [sel] on the objects of type [MergeQueueEntry] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MergeQueueEntry" sel ids
