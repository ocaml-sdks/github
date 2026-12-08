(** The input object [MergeQueueParametersInput].

Merges must be performed via a merge queue. *)

open Graphql_select

type t = Types.merge_queue_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [check_response_timeout_minutes]: Maximum time for a required status check to report a conclusion. After this much time has elapsed, checks that have not reported a conclusion will be assumed to have failed}
 {- [grouping_strategy]: When set to ALLGREEN, the merge commit created by merge queue for each PR in the group must pass all required checks to merge. When set to HEADGREEN, only the commit at the head of the merge group, i.e. the commit containing changes from all of the PRs in the group, must pass its required checks to merge.}
 {- [max_entries_to_build]: Limit the number of queued pull requests requesting checks and workflow runs at the same time.}
 {- [max_entries_to_merge]: The maximum number of PRs that will be merged together in a group.}
 {- [merge_method]: Method to use when merging changes from queued pull requests.}
 {- [min_entries_to_merge]: The minimum number of PRs that will be merged together in a group.}
 {- [min_entries_to_merge_wait_minutes]: The time merge queue should wait after the first PR is added to the queue for the minimum group size to be met. After this time has elapsed, the minimum group size will be ignored and a smaller group will be merged.}} *)
let make ~check_response_timeout_minutes ~grouping_strategy
    ~max_entries_to_build ~max_entries_to_merge ~merge_method
    ~min_entries_to_merge ~min_entries_to_merge_wait_minutes () : t =
  Input.make
    [
      Input.field "checkResponseTimeoutMinutes" Scalar.small_int
        check_response_timeout_minutes;
      Input.field "groupingStrategy" Merge_queue_grouping_strategy.jsont
        grouping_strategy;
      Input.field "maxEntriesToBuild" Scalar.small_int max_entries_to_build;
      Input.field "maxEntriesToMerge" Scalar.small_int max_entries_to_merge;
      Input.field "mergeMethod" Merge_queue_merge_method.jsont merge_method;
      Input.field "minEntriesToMerge" Scalar.small_int min_entries_to_merge;
      Input.field "minEntriesToMergeWaitMinutes" Scalar.small_int
        min_entries_to_merge_wait_minutes;
    ]
