(** The object type [MergeQueueConfiguration].

Configuration for a MergeQueue *)

open Graphql_select

type t = Types.merge_queue_configuration

(** The amount of time in minutes to wait for a check response before considering it a failure. *)
let check_response_timeout : (int option, t) Selection.t =
  Field.scalar "checkResponseTimeout" "Int" Field.named Scalar.small_int

(** The maximum number of entries to build at once. *)
let maximum_entries_to_build : (int option, t) Selection.t =
  Field.scalar "maximumEntriesToBuild" "Int" Field.named Scalar.small_int

(** The maximum number of entries to merge at once. *)
let maximum_entries_to_merge : (int option, t) Selection.t =
  Field.scalar "maximumEntriesToMerge" "Int" Field.named Scalar.small_int

(** The merge method to use for this queue. *)
let merge_method : (Types.pull_request_merge_method option, t) Selection.t =
  Field.scalar "mergeMethod" "PullRequestMergeMethod" Field.named
    Pull_request_merge_method.jsont

(** The strategy to use when merging entries. *)
let merging_strategy :
    (Types.merge_queue_merging_strategy option, t) Selection.t =
  Field.scalar "mergingStrategy" "MergeQueueMergingStrategy" Field.named
    Merge_queue_merging_strategy.jsont

(** The minimum number of entries required to merge at once. *)
let minimum_entries_to_merge : (int option, t) Selection.t =
  Field.scalar "minimumEntriesToMerge" "Int" Field.named Scalar.small_int

(** The amount of time in minutes to wait before ignoring the minumum number of entries in the queue requirement and merging a collection of entries *)
let minimum_entries_to_merge_wait_time : (int option, t) Selection.t =
  Field.scalar "minimumEntriesToMergeWaitTime" "Int" Field.named
    Scalar.small_int
