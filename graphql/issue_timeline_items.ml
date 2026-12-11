(** The union [IssueTimelineItems].

An item in an issue timeline *)

open Graphql_select

type t = Types.issue_timeline_items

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

(** [on_assigned_event sel] is [sel] on the objects of type [AssignedEvent], and [None] on the others. *)
let on_assigned_event (sel : ('a, Types.assigned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AssignedEvent" [ "AssignedEvent" ] sel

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

(** [on_disconnected_event sel] is [sel] on the objects of type [DisconnectedEvent], and [None] on the others. *)
let on_disconnected_event (sel : ('a, Types.disconnected_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DisconnectedEvent" [ "DisconnectedEvent" ] sel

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

(** [on_referenced_event sel] is [sel] on the objects of type [ReferencedEvent], and [None] on the others. *)
let on_referenced_event (sel : ('a, Types.referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReferencedEvent" [ "ReferencedEvent" ] sel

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

(** [on_renamed_title_event sel] is [sel] on the objects of type [RenamedTitleEvent], and [None] on the others. *)
let on_renamed_title_event (sel : ('a, Types.renamed_title_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RenamedTitleEvent" [ "RenamedTitleEvent" ] sel

(** [on_reopened_event sel] is [sel] on the objects of type [ReopenedEvent], and [None] on the others. *)
let on_reopened_event (sel : ('a, Types.reopened_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReopenedEvent" [ "ReopenedEvent" ] sel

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
  Field.on "Comment" [ "IssueComment" ] sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable" [ "IssueComment" ] sel

(** [on_minimizable sel] is [sel] on the objects that implement [Minimizable], and [None] on the others. *)
let on_minimizable (sel : ('a, Types.minimizable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Minimizable" [ "IssueComment" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "AddedToProjectEvent";
      "AddedToProjectV2Event";
      "AssignedEvent";
      "BlockedByAddedEvent";
      "BlockedByRemovedEvent";
      "BlockingAddedEvent";
      "BlockingRemovedEvent";
      "ClosedEvent";
      "CommentDeletedEvent";
      "ConnectedEvent";
      "ConvertedFromDraftEvent";
      "ConvertedNoteToIssueEvent";
      "ConvertedToDiscussionEvent";
      "CrossReferencedEvent";
      "DemilestonedEvent";
      "DisconnectedEvent";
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
      "MilestonedEvent";
      "MovedColumnsInProjectEvent";
      "ParentIssueAddedEvent";
      "ParentIssueRemovedEvent";
      "PinnedEvent";
      "ProjectV2ItemStatusChangedEvent";
      "ReferencedEvent";
      "RemovedFromProjectEvent";
      "RemovedFromProjectV2Event";
      "RenamedTitleEvent";
      "ReopenedEvent";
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
  Field.on "Reactable" [ "IssueComment" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode" [ "IssueComment" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable"
    [ "ClosedEvent"; "CrossReferencedEvent" ]
    sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable" [ "IssueComment" ] sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment" [ "IssueComment" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(added_to_project_event :
       ('a, Types.added_to_project_event) Selection.t option)
    ?(added_to_project_v2_event :
       ('a, Types.added_to_project_v2_event) Selection.t option)
    ?(assigned_event : ('a, Types.assigned_event) Selection.t option)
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
    ?(converted_from_draft_event :
       ('a, Types.converted_from_draft_event) Selection.t option)
    ?(converted_note_to_issue_event :
       ('a, Types.converted_note_to_issue_event) Selection.t option)
    ?(converted_to_discussion_event :
       ('a, Types.converted_to_discussion_event) Selection.t option)
    ?(cross_referenced_event :
       ('a, Types.cross_referenced_event) Selection.t option)
    ?(demilestoned_event : ('a, Types.demilestoned_event) Selection.t option)
    ?(disconnected_event : ('a, Types.disconnected_event) Selection.t option)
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
    ?(referenced_event : ('a, Types.referenced_event) Selection.t option)
    ?(removed_from_project_event :
       ('a, Types.removed_from_project_event) Selection.t option)
    ?(removed_from_project_v2_event :
       ('a, Types.removed_from_project_v2_event) Selection.t option)
    ?(renamed_title_event : ('a, Types.renamed_title_event) Selection.t option)
    ?(reopened_event : ('a, Types.reopened_event) Selection.t option)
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
        (Field.case "AddedToProjectEvent" [ "AddedToProjectEvent" ])
        added_to_project_event;
      Option.map
        (Field.case "AddedToProjectV2Event" [ "AddedToProjectV2Event" ])
        added_to_project_v2_event;
      Option.map (Field.case "AssignedEvent" [ "AssignedEvent" ]) assigned_event;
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
      Option.map
        (Field.case "DisconnectedEvent" [ "DisconnectedEvent" ])
        disconnected_event;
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
        (Field.case "ReferencedEvent" [ "ReferencedEvent" ])
        referenced_event;
      Option.map
        (Field.case "RemovedFromProjectEvent" [ "RemovedFromProjectEvent" ])
        removed_from_project_event;
      Option.map
        (Field.case "RemovedFromProjectV2Event" [ "RemovedFromProjectV2Event" ])
        removed_from_project_v2_event;
      Option.map
        (Field.case "RenamedTitleEvent" [ "RenamedTitleEvent" ])
        renamed_title_event;
      Option.map (Field.case "ReopenedEvent" [ "ReopenedEvent" ]) reopened_event;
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
