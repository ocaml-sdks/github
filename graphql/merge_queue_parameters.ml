(** The object type [MergeQueueParameters].

Merges must be performed via a merge queue. *)

open Graphql_select

type t = Types.merge_queue_parameters

(** Maximum time for a required status check to report a conclusion. After this much time has elapsed, checks that have not reported a conclusion will be assumed to have failed *)
let check_response_timeout_minutes : (int, t) Selection.t =
  Field.scalar "checkResponseTimeoutMinutes" "Int"
    Field.(non_null named)
    Scalar.small_int

(** When set to ALLGREEN, the merge commit created by merge queue for each PR in the group must pass all required checks to merge. When set to HEADGREEN, only the commit at the head of the merge group, i.e. the commit containing changes from all of the PRs in the group, must pass its required checks to merge. *)
let grouping_strategy : (Types.merge_queue_grouping_strategy, t) Selection.t =
  Field.scalar "groupingStrategy" "MergeQueueGroupingStrategy"
    Field.(non_null named)
    Merge_queue_grouping_strategy.jsont

(** Limit the number of queued pull requests requesting checks and workflow runs at the same time. *)
let max_entries_to_build : (int, t) Selection.t =
  Field.scalar "maxEntriesToBuild" "Int" Field.(non_null named) Scalar.small_int

(** The maximum number of PRs that will be merged together in a group. *)
let max_entries_to_merge : (int, t) Selection.t =
  Field.scalar "maxEntriesToMerge" "Int" Field.(non_null named) Scalar.small_int

(** Method to use when merging changes from queued pull requests. *)
let merge_method : (Types.merge_queue_merge_method, t) Selection.t =
  Field.scalar "mergeMethod" "MergeQueueMergeMethod"
    Field.(non_null named)
    Merge_queue_merge_method.jsont

(** The minimum number of PRs that will be merged together in a group. *)
let min_entries_to_merge : (int, t) Selection.t =
  Field.scalar "minEntriesToMerge" "Int" Field.(non_null named) Scalar.small_int

(** The time merge queue should wait after the first PR is added to the queue for the minimum group size to be met. After this time has elapsed, the minimum group size will be ignored and a smaller group will be merged. *)
let min_entries_to_merge_wait_minutes : (int, t) Selection.t =
  Field.scalar "minEntriesToMergeWaitMinutes" "Int"
    Field.(non_null named)
    Scalar.small_int
