(** The union [PullRequestTimelineItems].

An item in a pull request timeline *)

open Graphql_select

type t = Types.pull_request_timeline_items

(** [on_added_to_merge_queue_event sel] is [sel] on the objects of type [AddedToMergeQueueEvent], and [None] on the others. *)
let on_added_to_merge_queue_event
    (sel : ('a, Types.added_to_merge_queue_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AddedToMergeQueueEvent" [ "AddedToMergeQueueEvent" ] sel

(** [on_added_to_project_event sel] is [sel] on the objects of type [AddedToProjectEvent], and [None] on the others. *)
let on_added_to_project_event
    (sel : ('a, Types.added_to_project_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AddedToProjectEvent" [ "AddedToProjectEvent" ] sel

(** [on_added_to_project_v2_event sel] is [sel] on the objects of type [AddedToProjectV2Event], and [None] on the others. *)
let on_added_to_project_v2_event
    (sel : ('a, Types.added_to_project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AddedToProjectV2Event" [ "AddedToProjectV2Event" ] sel

(** [on_added_to_stack_event sel] is [sel] on the objects of type [AddedToStackEvent], and [None] on the others. *)
let on_added_to_stack_event (sel : ('a, Types.added_to_stack_event) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "AddedToStackEvent" [ "AddedToStackEvent" ] sel

(** [on_assigned_event sel] is [sel] on the objects of type [AssignedEvent], and [None] on the others. *)
let on_assigned_event (sel : ('a, Types.assigned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AssignedEvent" [ "AssignedEvent" ] sel

(** [on_auto_merge_disabled_event sel] is [sel] on the objects of type [AutoMergeDisabledEvent], and [None] on the others. *)
let on_auto_merge_disabled_event
    (sel : ('a, Types.auto_merge_disabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoMergeDisabledEvent" [ "AutoMergeDisabledEvent" ] sel

(** [on_auto_merge_enabled_event sel] is [sel] on the objects of type [AutoMergeEnabledEvent], and [None] on the others. *)
let on_auto_merge_enabled_event
    (sel : ('a, Types.auto_merge_enabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoMergeEnabledEvent" [ "AutoMergeEnabledEvent" ] sel

(** [on_auto_rebase_enabled_event sel] is [sel] on the objects of type [AutoRebaseEnabledEvent], and [None] on the others. *)
let on_auto_rebase_enabled_event
    (sel : ('a, Types.auto_rebase_enabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoRebaseEnabledEvent" [ "AutoRebaseEnabledEvent" ] sel

(** [on_auto_squash_enabled_event sel] is [sel] on the objects of type [AutoSquashEnabledEvent], and [None] on the others. *)
let on_auto_squash_enabled_event
    (sel : ('a, Types.auto_squash_enabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoSquashEnabledEvent" [ "AutoSquashEnabledEvent" ] sel

(** [on_automatic_base_change_failed_event sel] is [sel] on the objects of type [AutomaticBaseChangeFailedEvent], and [None] on the others. *)
let on_automatic_base_change_failed_event
    (sel : ('a, Types.automatic_base_change_failed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutomaticBaseChangeFailedEvent"
    [ "AutomaticBaseChangeFailedEvent" ]
    sel

(** [on_automatic_base_change_succeeded_event sel] is [sel] on the objects of type [AutomaticBaseChangeSucceededEvent], and [None] on the others. *)
let on_automatic_base_change_succeeded_event
    (sel : ('a, Types.automatic_base_change_succeeded_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutomaticBaseChangeSucceededEvent"
    [ "AutomaticBaseChangeSucceededEvent" ]
    sel

(** [on_base_ref_changed_event sel] is [sel] on the objects of type [BaseRefChangedEvent], and [None] on the others. *)
let on_base_ref_changed_event
    (sel : ('a, Types.base_ref_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BaseRefChangedEvent" [ "BaseRefChangedEvent" ] sel

(** [on_base_ref_deleted_event sel] is [sel] on the objects of type [BaseRefDeletedEvent], and [None] on the others. *)
let on_base_ref_deleted_event
    (sel : ('a, Types.base_ref_deleted_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BaseRefDeletedEvent" [ "BaseRefDeletedEvent" ] sel

(** [on_base_ref_force_pushed_event sel] is [sel] on the objects of type [BaseRefForcePushedEvent], and [None] on the others. *)
let on_base_ref_force_pushed_event
    (sel : ('a, Types.base_ref_force_pushed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BaseRefForcePushedEvent" [ "BaseRefForcePushedEvent" ] sel

(** [on_blocked_by_added_event sel] is [sel] on the objects of type [BlockedByAddedEvent], and [None] on the others. *)
let on_blocked_by_added_event
    (sel : ('a, Types.blocked_by_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BlockedByAddedEvent" [ "BlockedByAddedEvent" ] sel

(** [on_blocked_by_removed_event sel] is [sel] on the objects of type [BlockedByRemovedEvent], and [None] on the others. *)
let on_blocked_by_removed_event
    (sel : ('a, Types.blocked_by_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BlockedByRemovedEvent" [ "BlockedByRemovedEvent" ] sel

(** [on_blocking_added_event sel] is [sel] on the objects of type [BlockingAddedEvent], and [None] on the others. *)
let on_blocking_added_event (sel : ('a, Types.blocking_added_event) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "BlockingAddedEvent" [ "BlockingAddedEvent" ] sel

(** [on_blocking_removed_event sel] is [sel] on the objects of type [BlockingRemovedEvent], and [None] on the others. *)
let on_blocking_removed_event
    (sel : ('a, Types.blocking_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BlockingRemovedEvent" [ "BlockingRemovedEvent" ] sel

(** [on_closed_event sel] is [sel] on the objects of type [ClosedEvent], and [None] on the others. *)
let on_closed_event (sel : ('a, Types.closed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ClosedEvent" [ "ClosedEvent" ] sel

(** [on_comment_deleted_event sel] is [sel] on the objects of type [CommentDeletedEvent], and [None] on the others. *)
let on_comment_deleted_event
    (sel : ('a, Types.comment_deleted_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommentDeletedEvent" [ "CommentDeletedEvent" ] sel

(** [on_connected_event sel] is [sel] on the objects of type [ConnectedEvent], and [None] on the others. *)
let on_connected_event (sel : ('a, Types.connected_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConnectedEvent" [ "ConnectedEvent" ] sel

(** [on_convert_to_draft_event sel] is [sel] on the objects of type [ConvertToDraftEvent], and [None] on the others. *)
let on_convert_to_draft_event
    (sel : ('a, Types.convert_to_draft_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertToDraftEvent" [ "ConvertToDraftEvent" ] sel

(** [on_converted_from_draft_event sel] is [sel] on the objects of type [ConvertedFromDraftEvent], and [None] on the others. *)
let on_converted_from_draft_event
    (sel : ('a, Types.converted_from_draft_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertedFromDraftEvent" [ "ConvertedFromDraftEvent" ] sel

(** [on_converted_note_to_issue_event sel] is [sel] on the objects of type [ConvertedNoteToIssueEvent], and [None] on the others. *)
let on_converted_note_to_issue_event
    (sel : ('a, Types.converted_note_to_issue_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertedNoteToIssueEvent" [ "ConvertedNoteToIssueEvent" ] sel

(** [on_converted_to_discussion_event sel] is [sel] on the objects of type [ConvertedToDiscussionEvent], and [None] on the others. *)
let on_converted_to_discussion_event
    (sel : ('a, Types.converted_to_discussion_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertedToDiscussionEvent" [ "ConvertedToDiscussionEvent" ] sel

(** [on_cross_referenced_event sel] is [sel] on the objects of type [CrossReferencedEvent], and [None] on the others. *)
let on_cross_referenced_event
    (sel : ('a, Types.cross_referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CrossReferencedEvent" [ "CrossReferencedEvent" ] sel

(** [on_demilestoned_event sel] is [sel] on the objects of type [DemilestonedEvent], and [None] on the others. *)
let on_demilestoned_event (sel : ('a, Types.demilestoned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DemilestonedEvent" [ "DemilestonedEvent" ] sel

(** [on_deployed_event sel] is [sel] on the objects of type [DeployedEvent], and [None] on the others. *)
let on_deployed_event (sel : ('a, Types.deployed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DeployedEvent" [ "DeployedEvent" ] sel

(** [on_deployment_environment_changed_event sel] is [sel] on the objects of type [DeploymentEnvironmentChangedEvent], and [None] on the others. *)
let on_deployment_environment_changed_event
    (sel : ('a, Types.deployment_environment_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DeploymentEnvironmentChangedEvent"
    [ "DeploymentEnvironmentChangedEvent" ]
    sel

(** [on_disconnected_event sel] is [sel] on the objects of type [DisconnectedEvent], and [None] on the others. *)
let on_disconnected_event (sel : ('a, Types.disconnected_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DisconnectedEvent" [ "DisconnectedEvent" ] sel

(** [on_head_ref_deleted_event sel] is [sel] on the objects of type [HeadRefDeletedEvent], and [None] on the others. *)
let on_head_ref_deleted_event
    (sel : ('a, Types.head_ref_deleted_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HeadRefDeletedEvent" [ "HeadRefDeletedEvent" ] sel

(** [on_head_ref_force_pushed_event sel] is [sel] on the objects of type [HeadRefForcePushedEvent], and [None] on the others. *)
let on_head_ref_force_pushed_event
    (sel : ('a, Types.head_ref_force_pushed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HeadRefForcePushedEvent" [ "HeadRefForcePushedEvent" ] sel

(** [on_head_ref_restored_event sel] is [sel] on the objects of type [HeadRefRestoredEvent], and [None] on the others. *)
let on_head_ref_restored_event
    (sel : ('a, Types.head_ref_restored_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HeadRefRestoredEvent" [ "HeadRefRestoredEvent" ] sel

(** [on_issue_comment sel] is [sel] on the objects of type [IssueComment], and [None] on the others. *)
let on_issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueComment" [ "IssueComment" ] sel

(** [on_issue_comment_pinned_event sel] is [sel] on the objects of type [IssueCommentPinnedEvent], and [None] on the others. *)
let on_issue_comment_pinned_event
    (sel : ('a, Types.issue_comment_pinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueCommentPinnedEvent" [ "IssueCommentPinnedEvent" ] sel

(** [on_issue_comment_unpinned_event sel] is [sel] on the objects of type [IssueCommentUnpinnedEvent], and [None] on the others. *)
let on_issue_comment_unpinned_event
    (sel : ('a, Types.issue_comment_unpinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueCommentUnpinnedEvent" [ "IssueCommentUnpinnedEvent" ] sel

(** [on_issue_field_added_event sel] is [sel] on the objects of type [IssueFieldAddedEvent], and [None] on the others. *)
let on_issue_field_added_event
    (sel : ('a, Types.issue_field_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldAddedEvent" [ "IssueFieldAddedEvent" ] sel

(** [on_issue_field_changed_event sel] is [sel] on the objects of type [IssueFieldChangedEvent], and [None] on the others. *)
let on_issue_field_changed_event
    (sel : ('a, Types.issue_field_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldChangedEvent" [ "IssueFieldChangedEvent" ] sel

(** [on_issue_field_removed_event sel] is [sel] on the objects of type [IssueFieldRemovedEvent], and [None] on the others. *)
let on_issue_field_removed_event
    (sel : ('a, Types.issue_field_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldRemovedEvent" [ "IssueFieldRemovedEvent" ] sel

(** [on_issue_type_added_event sel] is [sel] on the objects of type [IssueTypeAddedEvent], and [None] on the others. *)
let on_issue_type_added_event
    (sel : ('a, Types.issue_type_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueTypeAddedEvent" [ "IssueTypeAddedEvent" ] sel

(** [on_issue_type_changed_event sel] is [sel] on the objects of type [IssueTypeChangedEvent], and [None] on the others. *)
let on_issue_type_changed_event
    (sel : ('a, Types.issue_type_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueTypeChangedEvent" [ "IssueTypeChangedEvent" ] sel

(** [on_issue_type_removed_event sel] is [sel] on the objects of type [IssueTypeRemovedEvent], and [None] on the others. *)
let on_issue_type_removed_event
    (sel : ('a, Types.issue_type_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueTypeRemovedEvent" [ "IssueTypeRemovedEvent" ] sel

(** [on_labeled_event sel] is [sel] on the objects of type [LabeledEvent], and [None] on the others. *)
let on_labeled_event (sel : ('a, Types.labeled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LabeledEvent" [ "LabeledEvent" ] sel

(** [on_locked_event sel] is [sel] on the objects of type [LockedEvent], and [None] on the others. *)
let on_locked_event (sel : ('a, Types.locked_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LockedEvent" [ "LockedEvent" ] sel

(** [on_marked_as_duplicate_event sel] is [sel] on the objects of type [MarkedAsDuplicateEvent], and [None] on the others. *)
let on_marked_as_duplicate_event
    (sel : ('a, Types.marked_as_duplicate_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MarkedAsDuplicateEvent" [ "MarkedAsDuplicateEvent" ] sel

(** [on_mentioned_event sel] is [sel] on the objects of type [MentionedEvent], and [None] on the others. *)
let on_mentioned_event (sel : ('a, Types.mentioned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MentionedEvent" [ "MentionedEvent" ] sel

(** [on_merged_event sel] is [sel] on the objects of type [MergedEvent], and [None] on the others. *)
let on_merged_event (sel : ('a, Types.merged_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MergedEvent" [ "MergedEvent" ] sel

(** [on_milestoned_event sel] is [sel] on the objects of type [MilestonedEvent], and [None] on the others. *)
let on_milestoned_event (sel : ('a, Types.milestoned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MilestonedEvent" [ "MilestonedEvent" ] sel

(** [on_moved_columns_in_project_event sel] is [sel] on the objects of type [MovedColumnsInProjectEvent], and [None] on the others. *)
let on_moved_columns_in_project_event
    (sel : ('a, Types.moved_columns_in_project_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MovedColumnsInProjectEvent" [ "MovedColumnsInProjectEvent" ] sel

(** [on_parent_issue_added_event sel] is [sel] on the objects of type [ParentIssueAddedEvent], and [None] on the others. *)
let on_parent_issue_added_event
    (sel : ('a, Types.parent_issue_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ParentIssueAddedEvent" [ "ParentIssueAddedEvent" ] sel

(** [on_parent_issue_removed_event sel] is [sel] on the objects of type [ParentIssueRemovedEvent], and [None] on the others. *)
let on_parent_issue_removed_event
    (sel : ('a, Types.parent_issue_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ParentIssueRemovedEvent" [ "ParentIssueRemovedEvent" ] sel

(** [on_pinned_event sel] is [sel] on the objects of type [PinnedEvent], and [None] on the others. *)
let on_pinned_event (sel : ('a, Types.pinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PinnedEvent" [ "PinnedEvent" ] sel

(** [on_project_v2_item_status_changed_event sel] is [sel] on the objects of type [ProjectV2ItemStatusChangedEvent], and [None] on the others. *)
let on_project_v2_item_status_changed_event
    (sel : ('a, Types.project_v2_item_status_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemStatusChangedEvent"
    [ "ProjectV2ItemStatusChangedEvent" ]
    sel

(** [on_pull_request_commit sel] is [sel] on the objects of type [PullRequestCommit], and [None] on the others. *)
let on_pull_request_commit (sel : ('a, Types.pull_request_commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestCommit" [ "PullRequestCommit" ] sel

(** [on_pull_request_commit_comment_thread sel] is [sel] on the objects of type [PullRequestCommitCommentThread], and [None] on the others. *)
let on_pull_request_commit_comment_thread
    (sel : ('a, Types.pull_request_commit_comment_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestCommitCommentThread"
    [ "PullRequestCommitCommentThread" ]
    sel

(** [on_pull_request_review sel] is [sel] on the objects of type [PullRequestReview], and [None] on the others. *)
let on_pull_request_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReview" [ "PullRequestReview" ] sel

(** [on_pull_request_review_thread sel] is [sel] on the objects of type [PullRequestReviewThread], and [None] on the others. *)
let on_pull_request_review_thread
    (sel : ('a, Types.pull_request_review_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewThread" [ "PullRequestReviewThread" ] sel

(** [on_pull_request_revision_marker sel] is [sel] on the objects of type [PullRequestRevisionMarker], and [None] on the others. *)
let on_pull_request_revision_marker
    (sel : ('a, Types.pull_request_revision_marker) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestRevisionMarker" [ "PullRequestRevisionMarker" ] sel

(** [on_ready_for_review_event sel] is [sel] on the objects of type [ReadyForReviewEvent], and [None] on the others. *)
let on_ready_for_review_event
    (sel : ('a, Types.ready_for_review_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReadyForReviewEvent" [ "ReadyForReviewEvent" ] sel

(** [on_referenced_event sel] is [sel] on the objects of type [ReferencedEvent], and [None] on the others. *)
let on_referenced_event (sel : ('a, Types.referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReferencedEvent" [ "ReferencedEvent" ] sel

(** [on_removed_from_merge_queue_event sel] is [sel] on the objects of type [RemovedFromMergeQueueEvent], and [None] on the others. *)
let on_removed_from_merge_queue_event
    (sel : ('a, Types.removed_from_merge_queue_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromMergeQueueEvent" [ "RemovedFromMergeQueueEvent" ] sel

(** [on_removed_from_project_event sel] is [sel] on the objects of type [RemovedFromProjectEvent], and [None] on the others. *)
let on_removed_from_project_event
    (sel : ('a, Types.removed_from_project_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromProjectEvent" [ "RemovedFromProjectEvent" ] sel

(** [on_removed_from_project_v2_event sel] is [sel] on the objects of type [RemovedFromProjectV2Event], and [None] on the others. *)
let on_removed_from_project_v2_event
    (sel : ('a, Types.removed_from_project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromProjectV2Event" [ "RemovedFromProjectV2Event" ] sel

(** [on_removed_from_stack_event sel] is [sel] on the objects of type [RemovedFromStackEvent], and [None] on the others. *)
let on_removed_from_stack_event
    (sel : ('a, Types.removed_from_stack_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromStackEvent" [ "RemovedFromStackEvent" ] sel

(** [on_renamed_title_event sel] is [sel] on the objects of type [RenamedTitleEvent], and [None] on the others. *)
let on_renamed_title_event (sel : ('a, Types.renamed_title_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RenamedTitleEvent" [ "RenamedTitleEvent" ] sel

(** [on_reopened_event sel] is [sel] on the objects of type [ReopenedEvent], and [None] on the others. *)
let on_reopened_event (sel : ('a, Types.reopened_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReopenedEvent" [ "ReopenedEvent" ] sel

(** [on_review_dismissed_event sel] is [sel] on the objects of type [ReviewDismissedEvent], and [None] on the others. *)
let on_review_dismissed_event
    (sel : ('a, Types.review_dismissed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewDismissedEvent" [ "ReviewDismissedEvent" ] sel

(** [on_review_request_removed_event sel] is [sel] on the objects of type [ReviewRequestRemovedEvent], and [None] on the others. *)
let on_review_request_removed_event
    (sel : ('a, Types.review_request_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewRequestRemovedEvent" [ "ReviewRequestRemovedEvent" ] sel

(** [on_review_requested_event sel] is [sel] on the objects of type [ReviewRequestedEvent], and [None] on the others. *)
let on_review_requested_event
    (sel : ('a, Types.review_requested_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewRequestedEvent" [ "ReviewRequestedEvent" ] sel

(** [on_sub_issue_added_event sel] is [sel] on the objects of type [SubIssueAddedEvent], and [None] on the others. *)
let on_sub_issue_added_event
    (sel : ('a, Types.sub_issue_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubIssueAddedEvent" [ "SubIssueAddedEvent" ] sel

(** [on_sub_issue_removed_event sel] is [sel] on the objects of type [SubIssueRemovedEvent], and [None] on the others. *)
let on_sub_issue_removed_event
    (sel : ('a, Types.sub_issue_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubIssueRemovedEvent" [ "SubIssueRemovedEvent" ] sel

(** [on_subscribed_event sel] is [sel] on the objects of type [SubscribedEvent], and [None] on the others. *)
let on_subscribed_event (sel : ('a, Types.subscribed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribedEvent" [ "SubscribedEvent" ] sel

(** [on_transferred_event sel] is [sel] on the objects of type [TransferredEvent], and [None] on the others. *)
let on_transferred_event (sel : ('a, Types.transferred_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TransferredEvent" [ "TransferredEvent" ] sel

(** [on_unassigned_event sel] is [sel] on the objects of type [UnassignedEvent], and [None] on the others. *)
let on_unassigned_event (sel : ('a, Types.unassigned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnassignedEvent" [ "UnassignedEvent" ] sel

(** [on_unlabeled_event sel] is [sel] on the objects of type [UnlabeledEvent], and [None] on the others. *)
let on_unlabeled_event (sel : ('a, Types.unlabeled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnlabeledEvent" [ "UnlabeledEvent" ] sel

(** [on_unlocked_event sel] is [sel] on the objects of type [UnlockedEvent], and [None] on the others. *)
let on_unlocked_event (sel : ('a, Types.unlocked_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnlockedEvent" [ "UnlockedEvent" ] sel

(** [on_unmarked_as_duplicate_event sel] is [sel] on the objects of type [UnmarkedAsDuplicateEvent], and [None] on the others. *)
let on_unmarked_as_duplicate_event
    (sel : ('a, Types.unmarked_as_duplicate_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnmarkedAsDuplicateEvent" [ "UnmarkedAsDuplicateEvent" ] sel

(** [on_unpinned_event sel] is [sel] on the objects of type [UnpinnedEvent], and [None] on the others. *)
let on_unpinned_event (sel : ('a, Types.unpinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnpinnedEvent" [ "UnpinnedEvent" ] sel

(** [on_unsubscribed_event sel] is [sel] on the objects of type [UnsubscribedEvent], and [None] on the others. *)
let on_unsubscribed_event (sel : ('a, Types.unsubscribed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnsubscribedEvent" [ "UnsubscribedEvent" ] sel

(** [on_user_blocked_event sel] is [sel] on the objects of type [UserBlockedEvent], and [None] on the others. *)
let on_user_blocked_event (sel : ('a, Types.user_blocked_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UserBlockedEvent" [ "UserBlockedEvent" ] sel

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment" [ "IssueComment"; "PullRequestReview" ] sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable" [ "IssueComment"; "PullRequestReview" ] sel

(** [on_minimizable sel] is [sel] on the objects that implement [Minimizable], and [None] on the others. *)
let on_minimizable (sel : ('a, Types.minimizable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Minimizable" [ "IssueComment"; "PullRequestReview" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "AddedToMergeQueueEvent";
      "AddedToProjectEvent";
      "AddedToProjectV2Event";
      "AddedToStackEvent";
      "AssignedEvent";
      "AutoMergeDisabledEvent";
      "AutoMergeEnabledEvent";
      "AutoRebaseEnabledEvent";
      "AutoSquashEnabledEvent";
      "AutomaticBaseChangeFailedEvent";
      "AutomaticBaseChangeSucceededEvent";
      "BaseRefChangedEvent";
      "BaseRefDeletedEvent";
      "BaseRefForcePushedEvent";
      "BlockedByAddedEvent";
      "BlockedByRemovedEvent";
      "BlockingAddedEvent";
      "BlockingRemovedEvent";
      "ClosedEvent";
      "CommentDeletedEvent";
      "ConnectedEvent";
      "ConvertToDraftEvent";
      "ConvertedFromDraftEvent";
      "ConvertedNoteToIssueEvent";
      "ConvertedToDiscussionEvent";
      "CrossReferencedEvent";
      "DemilestonedEvent";
      "DeployedEvent";
      "DeploymentEnvironmentChangedEvent";
      "DisconnectedEvent";
      "HeadRefDeletedEvent";
      "HeadRefForcePushedEvent";
      "HeadRefRestoredEvent";
      "IssueComment";
      "IssueCommentPinnedEvent";
      "IssueCommentUnpinnedEvent";
      "IssueFieldAddedEvent";
      "IssueFieldChangedEvent";
      "IssueFieldRemovedEvent";
      "IssueTypeAddedEvent";
      "IssueTypeChangedEvent";
      "IssueTypeRemovedEvent";
      "LabeledEvent";
      "LockedEvent";
      "MarkedAsDuplicateEvent";
      "MentionedEvent";
      "MergedEvent";
      "MilestonedEvent";
      "MovedColumnsInProjectEvent";
      "ParentIssueAddedEvent";
      "ParentIssueRemovedEvent";
      "PinnedEvent";
      "ProjectV2ItemStatusChangedEvent";
      "PullRequestCommit";
      "PullRequestCommitCommentThread";
      "PullRequestReview";
      "PullRequestReviewThread";
      "ReadyForReviewEvent";
      "ReferencedEvent";
      "RemovedFromMergeQueueEvent";
      "RemovedFromProjectEvent";
      "RemovedFromProjectV2Event";
      "RemovedFromStackEvent";
      "RenamedTitleEvent";
      "ReopenedEvent";
      "ReviewDismissedEvent";
      "ReviewRequestRemovedEvent";
      "ReviewRequestedEvent";
      "SubIssueAddedEvent";
      "SubIssueRemovedEvent";
      "SubscribedEvent";
      "TransferredEvent";
      "UnassignedEvent";
      "UnlabeledEvent";
      "UnlockedEvent";
      "UnmarkedAsDuplicateEvent";
      "UnpinnedEvent";
      "UnsubscribedEvent";
      "UserBlockedEvent";
    ]
    sel

(** [on_pinnable sel] is [sel] on the objects that implement [Pinnable], and [None] on the others. *)
let on_pinnable (sel : ('a, Types.pinnable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Pinnable" [ "IssueComment" ] sel

(** [on_project_v2_event sel] is [sel] on the objects that implement [ProjectV2Event], and [None] on the others. *)
let on_project_v2_event (sel : ('a, Types.project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Event"
    [
      "AddedToProjectV2Event";
      "ConvertedFromDraftEvent";
      "ProjectV2ItemStatusChangedEvent";
      "RemovedFromProjectV2Event";
    ]
    sel

(** [on_reactable sel] is [sel] on the objects that implement [Reactable], and [None] on the others. *)
let on_reactable (sel : ('a, Types.reactable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Reactable" [ "IssueComment"; "PullRequestReview" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode"
    [ "IssueComment"; "PullRequestCommitCommentThread"; "PullRequestReview" ]
    sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable"
    [
      "ClosedEvent";
      "ConvertToDraftEvent";
      "CrossReferencedEvent";
      "MergedEvent";
      "PullRequestCommit";
      "ReadyForReviewEvent";
      "ReviewDismissedEvent";
    ]
    sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable" [ "IssueComment"; "PullRequestReview" ] sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment" [ "IssueComment"; "PullRequestReview" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(added_to_merge_queue_event :
       ('a, Types.added_to_merge_queue_event) Selection.t option)
    ?(added_to_project_event :
       ('a, Types.added_to_project_event) Selection.t option)
    ?(added_to_project_v2_event :
       ('a, Types.added_to_project_v2_event) Selection.t option)
    ?(added_to_stack_event :
       ('a, Types.added_to_stack_event) Selection.t option)
    ?(assigned_event : ('a, Types.assigned_event) Selection.t option)
    ?(auto_merge_disabled_event :
       ('a, Types.auto_merge_disabled_event) Selection.t option)
    ?(auto_merge_enabled_event :
       ('a, Types.auto_merge_enabled_event) Selection.t option)
    ?(auto_rebase_enabled_event :
       ('a, Types.auto_rebase_enabled_event) Selection.t option)
    ?(auto_squash_enabled_event :
       ('a, Types.auto_squash_enabled_event) Selection.t option)
    ?(automatic_base_change_failed_event :
       ('a, Types.automatic_base_change_failed_event) Selection.t option)
    ?(automatic_base_change_succeeded_event :
       ('a, Types.automatic_base_change_succeeded_event) Selection.t option)
    ?(base_ref_changed_event :
       ('a, Types.base_ref_changed_event) Selection.t option)
    ?(base_ref_deleted_event :
       ('a, Types.base_ref_deleted_event) Selection.t option)
    ?(base_ref_force_pushed_event :
       ('a, Types.base_ref_force_pushed_event) Selection.t option)
    ?(blocked_by_added_event :
       ('a, Types.blocked_by_added_event) Selection.t option)
    ?(blocked_by_removed_event :
       ('a, Types.blocked_by_removed_event) Selection.t option)
    ?(blocking_added_event :
       ('a, Types.blocking_added_event) Selection.t option)
    ?(blocking_removed_event :
       ('a, Types.blocking_removed_event) Selection.t option)
    ?(closed_event : ('a, Types.closed_event) Selection.t option)
    ?(comment_deleted_event :
       ('a, Types.comment_deleted_event) Selection.t option)
    ?(connected_event : ('a, Types.connected_event) Selection.t option)
    ?(convert_to_draft_event :
       ('a, Types.convert_to_draft_event) Selection.t option)
    ?(converted_from_draft_event :
       ('a, Types.converted_from_draft_event) Selection.t option)
    ?(converted_note_to_issue_event :
       ('a, Types.converted_note_to_issue_event) Selection.t option)
    ?(converted_to_discussion_event :
       ('a, Types.converted_to_discussion_event) Selection.t option)
    ?(cross_referenced_event :
       ('a, Types.cross_referenced_event) Selection.t option)
    ?(demilestoned_event : ('a, Types.demilestoned_event) Selection.t option)
    ?(deployed_event : ('a, Types.deployed_event) Selection.t option)
    ?(deployment_environment_changed_event :
       ('a, Types.deployment_environment_changed_event) Selection.t option)
    ?(disconnected_event : ('a, Types.disconnected_event) Selection.t option)
    ?(head_ref_deleted_event :
       ('a, Types.head_ref_deleted_event) Selection.t option)
    ?(head_ref_force_pushed_event :
       ('a, Types.head_ref_force_pushed_event) Selection.t option)
    ?(head_ref_restored_event :
       ('a, Types.head_ref_restored_event) Selection.t option)
    ?(issue_comment : ('a, Types.issue_comment) Selection.t option)
    ?(issue_comment_pinned_event :
       ('a, Types.issue_comment_pinned_event) Selection.t option)
    ?(issue_comment_unpinned_event :
       ('a, Types.issue_comment_unpinned_event) Selection.t option)
    ?(issue_field_added_event :
       ('a, Types.issue_field_added_event) Selection.t option)
    ?(issue_field_changed_event :
       ('a, Types.issue_field_changed_event) Selection.t option)
    ?(issue_field_removed_event :
       ('a, Types.issue_field_removed_event) Selection.t option)
    ?(issue_type_added_event :
       ('a, Types.issue_type_added_event) Selection.t option)
    ?(issue_type_changed_event :
       ('a, Types.issue_type_changed_event) Selection.t option)
    ?(issue_type_removed_event :
       ('a, Types.issue_type_removed_event) Selection.t option)
    ?(labeled_event : ('a, Types.labeled_event) Selection.t option)
    ?(locked_event : ('a, Types.locked_event) Selection.t option)
    ?(marked_as_duplicate_event :
       ('a, Types.marked_as_duplicate_event) Selection.t option)
    ?(mentioned_event : ('a, Types.mentioned_event) Selection.t option)
    ?(merged_event : ('a, Types.merged_event) Selection.t option)
    ?(milestoned_event : ('a, Types.milestoned_event) Selection.t option)
    ?(moved_columns_in_project_event :
       ('a, Types.moved_columns_in_project_event) Selection.t option)
    ?(parent_issue_added_event :
       ('a, Types.parent_issue_added_event) Selection.t option)
    ?(parent_issue_removed_event :
       ('a, Types.parent_issue_removed_event) Selection.t option)
    ?(pinned_event : ('a, Types.pinned_event) Selection.t option)
    ?(project_v2_item_status_changed_event :
       ('a, Types.project_v2_item_status_changed_event) Selection.t option)
    ?(pull_request_commit : ('a, Types.pull_request_commit) Selection.t option)
    ?(pull_request_commit_comment_thread :
       ('a, Types.pull_request_commit_comment_thread) Selection.t option)
    ?(pull_request_review : ('a, Types.pull_request_review) Selection.t option)
    ?(pull_request_review_thread :
       ('a, Types.pull_request_review_thread) Selection.t option)
    ?(pull_request_revision_marker :
       ('a, Types.pull_request_revision_marker) Selection.t option)
    ?(ready_for_review_event :
       ('a, Types.ready_for_review_event) Selection.t option)
    ?(referenced_event : ('a, Types.referenced_event) Selection.t option)
    ?(removed_from_merge_queue_event :
       ('a, Types.removed_from_merge_queue_event) Selection.t option)
    ?(removed_from_project_event :
       ('a, Types.removed_from_project_event) Selection.t option)
    ?(removed_from_project_v2_event :
       ('a, Types.removed_from_project_v2_event) Selection.t option)
    ?(removed_from_stack_event :
       ('a, Types.removed_from_stack_event) Selection.t option)
    ?(renamed_title_event : ('a, Types.renamed_title_event) Selection.t option)
    ?(reopened_event : ('a, Types.reopened_event) Selection.t option)
    ?(review_dismissed_event :
       ('a, Types.review_dismissed_event) Selection.t option)
    ?(review_request_removed_event :
       ('a, Types.review_request_removed_event) Selection.t option)
    ?(review_requested_event :
       ('a, Types.review_requested_event) Selection.t option)
    ?(sub_issue_added_event :
       ('a, Types.sub_issue_added_event) Selection.t option)
    ?(sub_issue_removed_event :
       ('a, Types.sub_issue_removed_event) Selection.t option)
    ?(subscribed_event : ('a, Types.subscribed_event) Selection.t option)
    ?(transferred_event : ('a, Types.transferred_event) Selection.t option)
    ?(unassigned_event : ('a, Types.unassigned_event) Selection.t option)
    ?(unlabeled_event : ('a, Types.unlabeled_event) Selection.t option)
    ?(unlocked_event : ('a, Types.unlocked_event) Selection.t option)
    ?(unmarked_as_duplicate_event :
       ('a, Types.unmarked_as_duplicate_event) Selection.t option)
    ?(unpinned_event : ('a, Types.unpinned_event) Selection.t option)
    ?(unsubscribed_event : ('a, Types.unsubscribed_event) Selection.t option)
    ?(user_blocked_event : ('a, Types.user_blocked_event) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "AddedToMergeQueueEvent" [ "AddedToMergeQueueEvent" ])
        added_to_merge_queue_event;
      Option.map
        (Field.case "AddedToProjectEvent" [ "AddedToProjectEvent" ])
        added_to_project_event;
      Option.map
        (Field.case "AddedToProjectV2Event" [ "AddedToProjectV2Event" ])
        added_to_project_v2_event;
      Option.map
        (Field.case "AddedToStackEvent" [ "AddedToStackEvent" ])
        added_to_stack_event;
      Option.map (Field.case "AssignedEvent" [ "AssignedEvent" ]) assigned_event;
      Option.map
        (Field.case "AutoMergeDisabledEvent" [ "AutoMergeDisabledEvent" ])
        auto_merge_disabled_event;
      Option.map
        (Field.case "AutoMergeEnabledEvent" [ "AutoMergeEnabledEvent" ])
        auto_merge_enabled_event;
      Option.map
        (Field.case "AutoRebaseEnabledEvent" [ "AutoRebaseEnabledEvent" ])
        auto_rebase_enabled_event;
      Option.map
        (Field.case "AutoSquashEnabledEvent" [ "AutoSquashEnabledEvent" ])
        auto_squash_enabled_event;
      Option.map
        (Field.case "AutomaticBaseChangeFailedEvent"
           [ "AutomaticBaseChangeFailedEvent" ])
        automatic_base_change_failed_event;
      Option.map
        (Field.case "AutomaticBaseChangeSucceededEvent"
           [ "AutomaticBaseChangeSucceededEvent" ])
        automatic_base_change_succeeded_event;
      Option.map
        (Field.case "BaseRefChangedEvent" [ "BaseRefChangedEvent" ])
        base_ref_changed_event;
      Option.map
        (Field.case "BaseRefDeletedEvent" [ "BaseRefDeletedEvent" ])
        base_ref_deleted_event;
      Option.map
        (Field.case "BaseRefForcePushedEvent" [ "BaseRefForcePushedEvent" ])
        base_ref_force_pushed_event;
      Option.map
        (Field.case "BlockedByAddedEvent" [ "BlockedByAddedEvent" ])
        blocked_by_added_event;
      Option.map
        (Field.case "BlockedByRemovedEvent" [ "BlockedByRemovedEvent" ])
        blocked_by_removed_event;
      Option.map
        (Field.case "BlockingAddedEvent" [ "BlockingAddedEvent" ])
        blocking_added_event;
      Option.map
        (Field.case "BlockingRemovedEvent" [ "BlockingRemovedEvent" ])
        blocking_removed_event;
      Option.map (Field.case "ClosedEvent" [ "ClosedEvent" ]) closed_event;
      Option.map
        (Field.case "CommentDeletedEvent" [ "CommentDeletedEvent" ])
        comment_deleted_event;
      Option.map
        (Field.case "ConnectedEvent" [ "ConnectedEvent" ])
        connected_event;
      Option.map
        (Field.case "ConvertToDraftEvent" [ "ConvertToDraftEvent" ])
        convert_to_draft_event;
      Option.map
        (Field.case "ConvertedFromDraftEvent" [ "ConvertedFromDraftEvent" ])
        converted_from_draft_event;
      Option.map
        (Field.case "ConvertedNoteToIssueEvent" [ "ConvertedNoteToIssueEvent" ])
        converted_note_to_issue_event;
      Option.map
        (Field.case "ConvertedToDiscussionEvent"
           [ "ConvertedToDiscussionEvent" ])
        converted_to_discussion_event;
      Option.map
        (Field.case "CrossReferencedEvent" [ "CrossReferencedEvent" ])
        cross_referenced_event;
      Option.map
        (Field.case "DemilestonedEvent" [ "DemilestonedEvent" ])
        demilestoned_event;
      Option.map (Field.case "DeployedEvent" [ "DeployedEvent" ]) deployed_event;
      Option.map
        (Field.case "DeploymentEnvironmentChangedEvent"
           [ "DeploymentEnvironmentChangedEvent" ])
        deployment_environment_changed_event;
      Option.map
        (Field.case "DisconnectedEvent" [ "DisconnectedEvent" ])
        disconnected_event;
      Option.map
        (Field.case "HeadRefDeletedEvent" [ "HeadRefDeletedEvent" ])
        head_ref_deleted_event;
      Option.map
        (Field.case "HeadRefForcePushedEvent" [ "HeadRefForcePushedEvent" ])
        head_ref_force_pushed_event;
      Option.map
        (Field.case "HeadRefRestoredEvent" [ "HeadRefRestoredEvent" ])
        head_ref_restored_event;
      Option.map (Field.case "IssueComment" [ "IssueComment" ]) issue_comment;
      Option.map
        (Field.case "IssueCommentPinnedEvent" [ "IssueCommentPinnedEvent" ])
        issue_comment_pinned_event;
      Option.map
        (Field.case "IssueCommentUnpinnedEvent" [ "IssueCommentUnpinnedEvent" ])
        issue_comment_unpinned_event;
      Option.map
        (Field.case "IssueFieldAddedEvent" [ "IssueFieldAddedEvent" ])
        issue_field_added_event;
      Option.map
        (Field.case "IssueFieldChangedEvent" [ "IssueFieldChangedEvent" ])
        issue_field_changed_event;
      Option.map
        (Field.case "IssueFieldRemovedEvent" [ "IssueFieldRemovedEvent" ])
        issue_field_removed_event;
      Option.map
        (Field.case "IssueTypeAddedEvent" [ "IssueTypeAddedEvent" ])
        issue_type_added_event;
      Option.map
        (Field.case "IssueTypeChangedEvent" [ "IssueTypeChangedEvent" ])
        issue_type_changed_event;
      Option.map
        (Field.case "IssueTypeRemovedEvent" [ "IssueTypeRemovedEvent" ])
        issue_type_removed_event;
      Option.map (Field.case "LabeledEvent" [ "LabeledEvent" ]) labeled_event;
      Option.map (Field.case "LockedEvent" [ "LockedEvent" ]) locked_event;
      Option.map
        (Field.case "MarkedAsDuplicateEvent" [ "MarkedAsDuplicateEvent" ])
        marked_as_duplicate_event;
      Option.map
        (Field.case "MentionedEvent" [ "MentionedEvent" ])
        mentioned_event;
      Option.map (Field.case "MergedEvent" [ "MergedEvent" ]) merged_event;
      Option.map
        (Field.case "MilestonedEvent" [ "MilestonedEvent" ])
        milestoned_event;
      Option.map
        (Field.case "MovedColumnsInProjectEvent"
           [ "MovedColumnsInProjectEvent" ])
        moved_columns_in_project_event;
      Option.map
        (Field.case "ParentIssueAddedEvent" [ "ParentIssueAddedEvent" ])
        parent_issue_added_event;
      Option.map
        (Field.case "ParentIssueRemovedEvent" [ "ParentIssueRemovedEvent" ])
        parent_issue_removed_event;
      Option.map (Field.case "PinnedEvent" [ "PinnedEvent" ]) pinned_event;
      Option.map
        (Field.case "ProjectV2ItemStatusChangedEvent"
           [ "ProjectV2ItemStatusChangedEvent" ])
        project_v2_item_status_changed_event;
      Option.map
        (Field.case "PullRequestCommit" [ "PullRequestCommit" ])
        pull_request_commit;
      Option.map
        (Field.case "PullRequestCommitCommentThread"
           [ "PullRequestCommitCommentThread" ])
        pull_request_commit_comment_thread;
      Option.map
        (Field.case "PullRequestReview" [ "PullRequestReview" ])
        pull_request_review;
      Option.map
        (Field.case "PullRequestReviewThread" [ "PullRequestReviewThread" ])
        pull_request_review_thread;
      Option.map
        (Field.case "PullRequestRevisionMarker" [ "PullRequestRevisionMarker" ])
        pull_request_revision_marker;
      Option.map
        (Field.case "ReadyForReviewEvent" [ "ReadyForReviewEvent" ])
        ready_for_review_event;
      Option.map
        (Field.case "ReferencedEvent" [ "ReferencedEvent" ])
        referenced_event;
      Option.map
        (Field.case "RemovedFromMergeQueueEvent"
           [ "RemovedFromMergeQueueEvent" ])
        removed_from_merge_queue_event;
      Option.map
        (Field.case "RemovedFromProjectEvent" [ "RemovedFromProjectEvent" ])
        removed_from_project_event;
      Option.map
        (Field.case "RemovedFromProjectV2Event" [ "RemovedFromProjectV2Event" ])
        removed_from_project_v2_event;
      Option.map
        (Field.case "RemovedFromStackEvent" [ "RemovedFromStackEvent" ])
        removed_from_stack_event;
      Option.map
        (Field.case "RenamedTitleEvent" [ "RenamedTitleEvent" ])
        renamed_title_event;
      Option.map (Field.case "ReopenedEvent" [ "ReopenedEvent" ]) reopened_event;
      Option.map
        (Field.case "ReviewDismissedEvent" [ "ReviewDismissedEvent" ])
        review_dismissed_event;
      Option.map
        (Field.case "ReviewRequestRemovedEvent" [ "ReviewRequestRemovedEvent" ])
        review_request_removed_event;
      Option.map
        (Field.case "ReviewRequestedEvent" [ "ReviewRequestedEvent" ])
        review_requested_event;
      Option.map
        (Field.case "SubIssueAddedEvent" [ "SubIssueAddedEvent" ])
        sub_issue_added_event;
      Option.map
        (Field.case "SubIssueRemovedEvent" [ "SubIssueRemovedEvent" ])
        sub_issue_removed_event;
      Option.map
        (Field.case "SubscribedEvent" [ "SubscribedEvent" ])
        subscribed_event;
      Option.map
        (Field.case "TransferredEvent" [ "TransferredEvent" ])
        transferred_event;
      Option.map
        (Field.case "UnassignedEvent" [ "UnassignedEvent" ])
        unassigned_event;
      Option.map
        (Field.case "UnlabeledEvent" [ "UnlabeledEvent" ])
        unlabeled_event;
      Option.map (Field.case "UnlockedEvent" [ "UnlockedEvent" ]) unlocked_event;
      Option.map
        (Field.case "UnmarkedAsDuplicateEvent" [ "UnmarkedAsDuplicateEvent" ])
        unmarked_as_duplicate_event;
      Option.map (Field.case "UnpinnedEvent" [ "UnpinnedEvent" ]) unpinned_event;
      Option.map
        (Field.case "UnsubscribedEvent" [ "UnsubscribedEvent" ])
        unsubscribed_event;
      Option.map
        (Field.case "UserBlockedEvent" [ "UserBlockedEvent" ])
        user_blocked_event;
    ]
