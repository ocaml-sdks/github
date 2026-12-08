(** The enum [PullRequestTimelineItemsItemType].

The possible item types found in a timeline.

{ul
 {- [`PULL_REQUEST_COMMIT]: Represents a Git commit part of a pull request.}
 {- [`PULL_REQUEST_COMMIT_COMMENT_THREAD]: Represents a commit comment thread part of a pull request.}
 {- [`PULL_REQUEST_REVIEW]: A review object for a given pull request.}
 {- [`PULL_REQUEST_REVIEW_THREAD]: A threaded list of comments for a given pull request.}
 {- [`PULL_REQUEST_REVISION_MARKER]: Represents the latest point in the pull request timeline for which the viewer has seen the pull request's commits.}
 {- [`ADDED_TO_MERGE_QUEUE_EVENT]: Represents an 'added_to_merge_queue' event on a given pull request.}
 {- [`ADDED_TO_STACK_EVENT]: Represents an 'added_to_stack' event on a given pull request.}
 {- [`ARCHIVED_EVENT]: Represents an 'archived' event on a given pull request.}
 {- [`AUTOMATIC_BASE_CHANGE_FAILED_EVENT]: Represents a 'automatic_base_change_failed' event on a given pull request.}
 {- [`AUTOMATIC_BASE_CHANGE_SUCCEEDED_EVENT]: Represents a 'automatic_base_change_succeeded' event on a given pull request.}
 {- [`AUTO_MERGE_DISABLED_EVENT]: Represents a 'auto_merge_disabled' event on a given pull request.}
 {- [`AUTO_MERGE_ENABLED_EVENT]: Represents a 'auto_merge_enabled' event on a given pull request.}
 {- [`AUTO_REBASE_ENABLED_EVENT]: Represents a 'auto_rebase_enabled' event on a given pull request.}
 {- [`AUTO_SQUASH_ENABLED_EVENT]: Represents a 'auto_squash_enabled' event on a given pull request.}
 {- [`BASE_REF_CHANGED_EVENT]: Represents a 'base_ref_changed' event on a given issue or pull request.}
 {- [`BASE_REF_FORCE_PUSHED_EVENT]: Represents a 'base_ref_force_pushed' event on a given pull request.}
 {- [`BASE_REF_DELETED_EVENT]: Represents a 'base_ref_deleted' event on a given pull request.}
 {- [`CONVERT_TO_DRAFT_EVENT]: Represents a 'convert_to_draft' event on a given pull request.}
 {- [`DEPLOYED_EVENT]: Represents a 'deployed' event on a given pull request.}
 {- [`DEPLOYMENT_ENVIRONMENT_CHANGED_EVENT]: Represents a 'deployment_environment_changed' event on a given pull request.}
 {- [`HEAD_REF_DELETED_EVENT]: Represents a 'head_ref_deleted' event on a given pull request.}
 {- [`HEAD_REF_FORCE_PUSHED_EVENT]: Represents a 'head_ref_force_pushed' event on a given pull request.}
 {- [`HEAD_REF_RESTORED_EVENT]: Represents a 'head_ref_restored' event on a given pull request.}
 {- [`MERGED_EVENT]: Represents a 'merged' event on a given pull request.}
 {- [`READY_FOR_REVIEW_EVENT]: Represents a 'ready_for_review' event on a given pull request.}
 {- [`REMOVED_FROM_MERGE_QUEUE_EVENT]: Represents a 'removed_from_merge_queue' event on a given pull request.}
 {- [`REMOVED_FROM_STACK_EVENT]: Represents a 'removed_from_stack' event on a given pull request.}
 {- [`REVIEW_DISMISSED_EVENT]: Represents a 'review_dismissed' event on a given issue or pull request.}
 {- [`REVIEW_REQUESTED_EVENT]: Represents an 'review_requested' event on a given pull request.}
 {- [`REVIEW_REQUEST_REMOVED_EVENT]: Represents an 'review_request_removed' event on a given pull request.}
 {- [`UNARCHIVED_EVENT]: Represents an 'unarchived' event on a given pull request.}
 {- [`ISSUE_COMMENT]: Represents a comment on an Issue.}
 {- [`CROSS_REFERENCED_EVENT]: Represents a mention made by one issue or pull request to another.}
 {- [`ADDED_TO_PROJECT_EVENT]: Represents a 'added_to_project' event on a given issue or pull request.}
 {- [`ADDED_TO_PROJECT_V2_EVENT]: Represents a 'added_to_project_v2' event on a given issue or pull request.}
 {- [`ASSIGNED_EVENT]: Represents an 'assigned' event on any assignable object.}
 {- [`CLOSED_EVENT]: Represents a 'closed' event on any [Closable].}
 {- [`COMMENT_DELETED_EVENT]: Represents a 'comment_deleted' event on a given issue or pull request.}
 {- [`CONNECTED_EVENT]: Represents a 'connected' event on a given issue or pull request.}
 {- [`CONVERTED_FROM_DRAFT_EVENT]: Represents a 'converted_from_draft' event on a given issue or pull request.}
 {- [`CONVERTED_NOTE_TO_ISSUE_EVENT]: Represents a 'converted_note_to_issue' event on a given issue or pull request.}
 {- [`CONVERTED_TO_DISCUSSION_EVENT]: Represents a 'converted_to_discussion' event on a given issue.}
 {- [`DEMILESTONED_EVENT]: Represents a 'demilestoned' event on a given issue or pull request.}
 {- [`DISCONNECTED_EVENT]: Represents a 'disconnected' event on a given issue or pull request.}
 {- [`LABELED_EVENT]: Represents a 'labeled' event on a given issue or pull request.}
 {- [`LOCKED_EVENT]: Represents a 'locked' event on a given issue or pull request.}
 {- [`MARKED_AS_DUPLICATE_EVENT]: Represents a 'marked_as_duplicate' event on a given issue or pull request.}
 {- [`MENTIONED_EVENT]: Represents a 'mentioned' event on a given issue or pull request.}
 {- [`MILESTONED_EVENT]: Represents a 'milestoned' event on a given issue or pull request.}
 {- [`MOVED_COLUMNS_IN_PROJECT_EVENT]: Represents a 'moved_columns_in_project' event on a given issue or pull request.}
 {- [`PINNED_EVENT]: Represents a 'pinned' event on a given issue or pull request.}
 {- [`PROJECT_V2_ITEM_STATUS_CHANGED_EVENT]: Represents a 'project_v2_item_status_changed' event on a given issue or pull request.}
 {- [`REFERENCED_EVENT]: Represents a 'referenced' event on a given [ReferencedSubject].}
 {- [`REMOVED_FROM_PROJECT_EVENT]: Represents a 'removed_from_project' event on a given issue or pull request.}
 {- [`REMOVED_FROM_PROJECT_V2_EVENT]: Represents a 'removed_from_project_v2' event on a given issue or pull request.}
 {- [`RENAMED_TITLE_EVENT]: Represents a 'renamed' event on a given issue or pull request}
 {- [`REOPENED_EVENT]: Represents a 'reopened' event on any [Closable].}
 {- [`SUBSCRIBED_EVENT]: Represents a 'subscribed' event on a given [Subscribable].}
 {- [`TRANSFERRED_EVENT]: Represents a 'transferred' event on a given issue or pull request.}
 {- [`UNASSIGNED_EVENT]: Represents an 'unassigned' event on any assignable object.}
 {- [`UNLABELED_EVENT]: Represents an 'unlabeled' event on a given issue or pull request.}
 {- [`UNLOCKED_EVENT]: Represents an 'unlocked' event on a given issue or pull request.}
 {- [`USER_BLOCKED_EVENT]: Represents a 'user_blocked' event on a given user.}
 {- [`UNMARKED_AS_DUPLICATE_EVENT]: Represents an 'unmarked_as_duplicate' event on a given issue or pull request.}
 {- [`UNPINNED_EVENT]: Represents an 'unpinned' event on a given issue or pull request.}
 {- [`UNSUBSCRIBED_EVENT]: Represents an 'unsubscribed' event on a given [Subscribable].}
 {- [`ISSUE_COMMENT_PINNED_EVENT]: Represents a 'issue_comment_pinned' event on a given issue.}
 {- [`ISSUE_COMMENT_UNPINNED_EVENT]: Represents a 'issue_comment_unpinned' event on a given issue.}
 {- [`ISSUE_TYPE_ADDED_EVENT]: Represents a 'issue_type_added' event on a given issue.}
 {- [`ISSUE_TYPE_REMOVED_EVENT]: Represents a 'issue_type_removed' event on a given issue.}
 {- [`ISSUE_TYPE_CHANGED_EVENT]: Represents a 'issue_type_changed' event on a given issue.}
 {- [`ISSUE_FIELD_ADDED_EVENT]: Represents a 'issue_field_added' event on a given issue.}
 {- [`ISSUE_FIELD_REMOVED_EVENT]: Represents a 'issue_field_removed' event on a given issue.}
 {- [`ISSUE_FIELD_CHANGED_EVENT]: Represents a 'issue_field_changed' event on a given issue.}
 {- [`SUB_ISSUE_ADDED_EVENT]: Represents a 'sub_issue_added' event on a given issue.}
 {- [`SUB_ISSUE_REMOVED_EVENT]: Represents a 'sub_issue_removed' event on a given issue.}
 {- [`PARENT_ISSUE_ADDED_EVENT]: Represents a 'parent_issue_added' event on a given issue.}
 {- [`PARENT_ISSUE_REMOVED_EVENT]: Represents a 'parent_issue_removed' event on a given issue.}
 {- [`BLOCKED_BY_ADDED_EVENT]: Represents a 'blocked_by_added' event on a given issue.}
 {- [`BLOCKING_ADDED_EVENT]: Represents a 'blocking_added' event on a given issue.}
 {- [`BLOCKED_BY_REMOVED_EVENT]: Represents a 'blocked_by_removed' event on a given issue.}
 {- [`BLOCKING_REMOVED_EVENT]: Represents a 'blocking_removed' event on a given issue.}} *)

type t = Types.pull_request_timeline_items_item_type

let to_string : t -> string = function
  | `PULL_REQUEST_COMMIT -> "PULL_REQUEST_COMMIT"
  | `PULL_REQUEST_COMMIT_COMMENT_THREAD -> "PULL_REQUEST_COMMIT_COMMENT_THREAD"
  | `PULL_REQUEST_REVIEW -> "PULL_REQUEST_REVIEW"
  | `PULL_REQUEST_REVIEW_THREAD -> "PULL_REQUEST_REVIEW_THREAD"
  | `PULL_REQUEST_REVISION_MARKER -> "PULL_REQUEST_REVISION_MARKER"
  | `ADDED_TO_MERGE_QUEUE_EVENT -> "ADDED_TO_MERGE_QUEUE_EVENT"
  | `ADDED_TO_STACK_EVENT -> "ADDED_TO_STACK_EVENT"
  | `ARCHIVED_EVENT -> "ARCHIVED_EVENT"
  | `AUTOMATIC_BASE_CHANGE_FAILED_EVENT -> "AUTOMATIC_BASE_CHANGE_FAILED_EVENT"
  | `AUTOMATIC_BASE_CHANGE_SUCCEEDED_EVENT ->
      "AUTOMATIC_BASE_CHANGE_SUCCEEDED_EVENT"
  | `AUTO_MERGE_DISABLED_EVENT -> "AUTO_MERGE_DISABLED_EVENT"
  | `AUTO_MERGE_ENABLED_EVENT -> "AUTO_MERGE_ENABLED_EVENT"
  | `AUTO_REBASE_ENABLED_EVENT -> "AUTO_REBASE_ENABLED_EVENT"
  | `AUTO_SQUASH_ENABLED_EVENT -> "AUTO_SQUASH_ENABLED_EVENT"
  | `BASE_REF_CHANGED_EVENT -> "BASE_REF_CHANGED_EVENT"
  | `BASE_REF_FORCE_PUSHED_EVENT -> "BASE_REF_FORCE_PUSHED_EVENT"
  | `BASE_REF_DELETED_EVENT -> "BASE_REF_DELETED_EVENT"
  | `CONVERT_TO_DRAFT_EVENT -> "CONVERT_TO_DRAFT_EVENT"
  | `DEPLOYED_EVENT -> "DEPLOYED_EVENT"
  | `DEPLOYMENT_ENVIRONMENT_CHANGED_EVENT ->
      "DEPLOYMENT_ENVIRONMENT_CHANGED_EVENT"
  | `HEAD_REF_DELETED_EVENT -> "HEAD_REF_DELETED_EVENT"
  | `HEAD_REF_FORCE_PUSHED_EVENT -> "HEAD_REF_FORCE_PUSHED_EVENT"
  | `HEAD_REF_RESTORED_EVENT -> "HEAD_REF_RESTORED_EVENT"
  | `MERGED_EVENT -> "MERGED_EVENT"
  | `READY_FOR_REVIEW_EVENT -> "READY_FOR_REVIEW_EVENT"
  | `REMOVED_FROM_MERGE_QUEUE_EVENT -> "REMOVED_FROM_MERGE_QUEUE_EVENT"
  | `REMOVED_FROM_STACK_EVENT -> "REMOVED_FROM_STACK_EVENT"
  | `REVIEW_DISMISSED_EVENT -> "REVIEW_DISMISSED_EVENT"
  | `REVIEW_REQUESTED_EVENT -> "REVIEW_REQUESTED_EVENT"
  | `REVIEW_REQUEST_REMOVED_EVENT -> "REVIEW_REQUEST_REMOVED_EVENT"
  | `UNARCHIVED_EVENT -> "UNARCHIVED_EVENT"
  | `ISSUE_COMMENT -> "ISSUE_COMMENT"
  | `CROSS_REFERENCED_EVENT -> "CROSS_REFERENCED_EVENT"
  | `ADDED_TO_PROJECT_EVENT -> "ADDED_TO_PROJECT_EVENT"
  | `ADDED_TO_PROJECT_V2_EVENT -> "ADDED_TO_PROJECT_V2_EVENT"
  | `ASSIGNED_EVENT -> "ASSIGNED_EVENT"
  | `CLOSED_EVENT -> "CLOSED_EVENT"
  | `COMMENT_DELETED_EVENT -> "COMMENT_DELETED_EVENT"
  | `CONNECTED_EVENT -> "CONNECTED_EVENT"
  | `CONVERTED_FROM_DRAFT_EVENT -> "CONVERTED_FROM_DRAFT_EVENT"
  | `CONVERTED_NOTE_TO_ISSUE_EVENT -> "CONVERTED_NOTE_TO_ISSUE_EVENT"
  | `CONVERTED_TO_DISCUSSION_EVENT -> "CONVERTED_TO_DISCUSSION_EVENT"
  | `DEMILESTONED_EVENT -> "DEMILESTONED_EVENT"
  | `DISCONNECTED_EVENT -> "DISCONNECTED_EVENT"
  | `LABELED_EVENT -> "LABELED_EVENT"
  | `LOCKED_EVENT -> "LOCKED_EVENT"
  | `MARKED_AS_DUPLICATE_EVENT -> "MARKED_AS_DUPLICATE_EVENT"
  | `MENTIONED_EVENT -> "MENTIONED_EVENT"
  | `MILESTONED_EVENT -> "MILESTONED_EVENT"
  | `MOVED_COLUMNS_IN_PROJECT_EVENT -> "MOVED_COLUMNS_IN_PROJECT_EVENT"
  | `PINNED_EVENT -> "PINNED_EVENT"
  | `PROJECT_V2_ITEM_STATUS_CHANGED_EVENT ->
      "PROJECT_V2_ITEM_STATUS_CHANGED_EVENT"
  | `REFERENCED_EVENT -> "REFERENCED_EVENT"
  | `REMOVED_FROM_PROJECT_EVENT -> "REMOVED_FROM_PROJECT_EVENT"
  | `REMOVED_FROM_PROJECT_V2_EVENT -> "REMOVED_FROM_PROJECT_V2_EVENT"
  | `RENAMED_TITLE_EVENT -> "RENAMED_TITLE_EVENT"
  | `REOPENED_EVENT -> "REOPENED_EVENT"
  | `SUBSCRIBED_EVENT -> "SUBSCRIBED_EVENT"
  | `TRANSFERRED_EVENT -> "TRANSFERRED_EVENT"
  | `UNASSIGNED_EVENT -> "UNASSIGNED_EVENT"
  | `UNLABELED_EVENT -> "UNLABELED_EVENT"
  | `UNLOCKED_EVENT -> "UNLOCKED_EVENT"
  | `USER_BLOCKED_EVENT -> "USER_BLOCKED_EVENT"
  | `UNMARKED_AS_DUPLICATE_EVENT -> "UNMARKED_AS_DUPLICATE_EVENT"
  | `UNPINNED_EVENT -> "UNPINNED_EVENT"
  | `UNSUBSCRIBED_EVENT -> "UNSUBSCRIBED_EVENT"
  | `ISSUE_COMMENT_PINNED_EVENT -> "ISSUE_COMMENT_PINNED_EVENT"
  | `ISSUE_COMMENT_UNPINNED_EVENT -> "ISSUE_COMMENT_UNPINNED_EVENT"
  | `ISSUE_TYPE_ADDED_EVENT -> "ISSUE_TYPE_ADDED_EVENT"
  | `ISSUE_TYPE_REMOVED_EVENT -> "ISSUE_TYPE_REMOVED_EVENT"
  | `ISSUE_TYPE_CHANGED_EVENT -> "ISSUE_TYPE_CHANGED_EVENT"
  | `ISSUE_FIELD_ADDED_EVENT -> "ISSUE_FIELD_ADDED_EVENT"
  | `ISSUE_FIELD_REMOVED_EVENT -> "ISSUE_FIELD_REMOVED_EVENT"
  | `ISSUE_FIELD_CHANGED_EVENT -> "ISSUE_FIELD_CHANGED_EVENT"
  | `SUB_ISSUE_ADDED_EVENT -> "SUB_ISSUE_ADDED_EVENT"
  | `SUB_ISSUE_REMOVED_EVENT -> "SUB_ISSUE_REMOVED_EVENT"
  | `PARENT_ISSUE_ADDED_EVENT -> "PARENT_ISSUE_ADDED_EVENT"
  | `PARENT_ISSUE_REMOVED_EVENT -> "PARENT_ISSUE_REMOVED_EVENT"
  | `BLOCKED_BY_ADDED_EVENT -> "BLOCKED_BY_ADDED_EVENT"
  | `BLOCKING_ADDED_EVENT -> "BLOCKING_ADDED_EVENT"
  | `BLOCKED_BY_REMOVED_EVENT -> "BLOCKED_BY_REMOVED_EVENT"
  | `BLOCKING_REMOVED_EVENT -> "BLOCKING_REMOVED_EVENT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PULL_REQUEST_COMMIT" -> `PULL_REQUEST_COMMIT
  | "PULL_REQUEST_COMMIT_COMMENT_THREAD" -> `PULL_REQUEST_COMMIT_COMMENT_THREAD
  | "PULL_REQUEST_REVIEW" -> `PULL_REQUEST_REVIEW
  | "PULL_REQUEST_REVIEW_THREAD" -> `PULL_REQUEST_REVIEW_THREAD
  | "PULL_REQUEST_REVISION_MARKER" -> `PULL_REQUEST_REVISION_MARKER
  | "ADDED_TO_MERGE_QUEUE_EVENT" -> `ADDED_TO_MERGE_QUEUE_EVENT
  | "ADDED_TO_STACK_EVENT" -> `ADDED_TO_STACK_EVENT
  | "ARCHIVED_EVENT" -> `ARCHIVED_EVENT
  | "AUTOMATIC_BASE_CHANGE_FAILED_EVENT" -> `AUTOMATIC_BASE_CHANGE_FAILED_EVENT
  | "AUTOMATIC_BASE_CHANGE_SUCCEEDED_EVENT" ->
      `AUTOMATIC_BASE_CHANGE_SUCCEEDED_EVENT
  | "AUTO_MERGE_DISABLED_EVENT" -> `AUTO_MERGE_DISABLED_EVENT
  | "AUTO_MERGE_ENABLED_EVENT" -> `AUTO_MERGE_ENABLED_EVENT
  | "AUTO_REBASE_ENABLED_EVENT" -> `AUTO_REBASE_ENABLED_EVENT
  | "AUTO_SQUASH_ENABLED_EVENT" -> `AUTO_SQUASH_ENABLED_EVENT
  | "BASE_REF_CHANGED_EVENT" -> `BASE_REF_CHANGED_EVENT
  | "BASE_REF_FORCE_PUSHED_EVENT" -> `BASE_REF_FORCE_PUSHED_EVENT
  | "BASE_REF_DELETED_EVENT" -> `BASE_REF_DELETED_EVENT
  | "CONVERT_TO_DRAFT_EVENT" -> `CONVERT_TO_DRAFT_EVENT
  | "DEPLOYED_EVENT" -> `DEPLOYED_EVENT
  | "DEPLOYMENT_ENVIRONMENT_CHANGED_EVENT" ->
      `DEPLOYMENT_ENVIRONMENT_CHANGED_EVENT
  | "HEAD_REF_DELETED_EVENT" -> `HEAD_REF_DELETED_EVENT
  | "HEAD_REF_FORCE_PUSHED_EVENT" -> `HEAD_REF_FORCE_PUSHED_EVENT
  | "HEAD_REF_RESTORED_EVENT" -> `HEAD_REF_RESTORED_EVENT
  | "MERGED_EVENT" -> `MERGED_EVENT
  | "READY_FOR_REVIEW_EVENT" -> `READY_FOR_REVIEW_EVENT
  | "REMOVED_FROM_MERGE_QUEUE_EVENT" -> `REMOVED_FROM_MERGE_QUEUE_EVENT
  | "REMOVED_FROM_STACK_EVENT" -> `REMOVED_FROM_STACK_EVENT
  | "REVIEW_DISMISSED_EVENT" -> `REVIEW_DISMISSED_EVENT
  | "REVIEW_REQUESTED_EVENT" -> `REVIEW_REQUESTED_EVENT
  | "REVIEW_REQUEST_REMOVED_EVENT" -> `REVIEW_REQUEST_REMOVED_EVENT
  | "UNARCHIVED_EVENT" -> `UNARCHIVED_EVENT
  | "ISSUE_COMMENT" -> `ISSUE_COMMENT
  | "CROSS_REFERENCED_EVENT" -> `CROSS_REFERENCED_EVENT
  | "ADDED_TO_PROJECT_EVENT" -> `ADDED_TO_PROJECT_EVENT
  | "ADDED_TO_PROJECT_V2_EVENT" -> `ADDED_TO_PROJECT_V2_EVENT
  | "ASSIGNED_EVENT" -> `ASSIGNED_EVENT
  | "CLOSED_EVENT" -> `CLOSED_EVENT
  | "COMMENT_DELETED_EVENT" -> `COMMENT_DELETED_EVENT
  | "CONNECTED_EVENT" -> `CONNECTED_EVENT
  | "CONVERTED_FROM_DRAFT_EVENT" -> `CONVERTED_FROM_DRAFT_EVENT
  | "CONVERTED_NOTE_TO_ISSUE_EVENT" -> `CONVERTED_NOTE_TO_ISSUE_EVENT
  | "CONVERTED_TO_DISCUSSION_EVENT" -> `CONVERTED_TO_DISCUSSION_EVENT
  | "DEMILESTONED_EVENT" -> `DEMILESTONED_EVENT
  | "DISCONNECTED_EVENT" -> `DISCONNECTED_EVENT
  | "LABELED_EVENT" -> `LABELED_EVENT
  | "LOCKED_EVENT" -> `LOCKED_EVENT
  | "MARKED_AS_DUPLICATE_EVENT" -> `MARKED_AS_DUPLICATE_EVENT
  | "MENTIONED_EVENT" -> `MENTIONED_EVENT
  | "MILESTONED_EVENT" -> `MILESTONED_EVENT
  | "MOVED_COLUMNS_IN_PROJECT_EVENT" -> `MOVED_COLUMNS_IN_PROJECT_EVENT
  | "PINNED_EVENT" -> `PINNED_EVENT
  | "PROJECT_V2_ITEM_STATUS_CHANGED_EVENT" ->
      `PROJECT_V2_ITEM_STATUS_CHANGED_EVENT
  | "REFERENCED_EVENT" -> `REFERENCED_EVENT
  | "REMOVED_FROM_PROJECT_EVENT" -> `REMOVED_FROM_PROJECT_EVENT
  | "REMOVED_FROM_PROJECT_V2_EVENT" -> `REMOVED_FROM_PROJECT_V2_EVENT
  | "RENAMED_TITLE_EVENT" -> `RENAMED_TITLE_EVENT
  | "REOPENED_EVENT" -> `REOPENED_EVENT
  | "SUBSCRIBED_EVENT" -> `SUBSCRIBED_EVENT
  | "TRANSFERRED_EVENT" -> `TRANSFERRED_EVENT
  | "UNASSIGNED_EVENT" -> `UNASSIGNED_EVENT
  | "UNLABELED_EVENT" -> `UNLABELED_EVENT
  | "UNLOCKED_EVENT" -> `UNLOCKED_EVENT
  | "USER_BLOCKED_EVENT" -> `USER_BLOCKED_EVENT
  | "UNMARKED_AS_DUPLICATE_EVENT" -> `UNMARKED_AS_DUPLICATE_EVENT
  | "UNPINNED_EVENT" -> `UNPINNED_EVENT
  | "UNSUBSCRIBED_EVENT" -> `UNSUBSCRIBED_EVENT
  | "ISSUE_COMMENT_PINNED_EVENT" -> `ISSUE_COMMENT_PINNED_EVENT
  | "ISSUE_COMMENT_UNPINNED_EVENT" -> `ISSUE_COMMENT_UNPINNED_EVENT
  | "ISSUE_TYPE_ADDED_EVENT" -> `ISSUE_TYPE_ADDED_EVENT
  | "ISSUE_TYPE_REMOVED_EVENT" -> `ISSUE_TYPE_REMOVED_EVENT
  | "ISSUE_TYPE_CHANGED_EVENT" -> `ISSUE_TYPE_CHANGED_EVENT
  | "ISSUE_FIELD_ADDED_EVENT" -> `ISSUE_FIELD_ADDED_EVENT
  | "ISSUE_FIELD_REMOVED_EVENT" -> `ISSUE_FIELD_REMOVED_EVENT
  | "ISSUE_FIELD_CHANGED_EVENT" -> `ISSUE_FIELD_CHANGED_EVENT
  | "SUB_ISSUE_ADDED_EVENT" -> `SUB_ISSUE_ADDED_EVENT
  | "SUB_ISSUE_REMOVED_EVENT" -> `SUB_ISSUE_REMOVED_EVENT
  | "PARENT_ISSUE_ADDED_EVENT" -> `PARENT_ISSUE_ADDED_EVENT
  | "PARENT_ISSUE_REMOVED_EVENT" -> `PARENT_ISSUE_REMOVED_EVENT
  | "BLOCKED_BY_ADDED_EVENT" -> `BLOCKED_BY_ADDED_EVENT
  | "BLOCKING_ADDED_EVENT" -> `BLOCKING_ADDED_EVENT
  | "BLOCKED_BY_REMOVED_EVENT" -> `BLOCKED_BY_REMOVED_EVENT
  | "BLOCKING_REMOVED_EVENT" -> `BLOCKING_REMOVED_EVENT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestTimelineItemsItemType" ~dec:of_string
         ~enc:to_string Jsont.string))
