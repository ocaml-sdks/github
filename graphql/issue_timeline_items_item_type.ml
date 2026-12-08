(** The enum [IssueTimelineItemsItemType].

The possible item types found in a timeline.

{ul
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

type t = Types.issue_timeline_items_item_type

let to_string : t -> string = function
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
      (Jsont.map ~kind:"IssueTimelineItemsItemType" ~dec:of_string
         ~enc:to_string Jsont.string))
