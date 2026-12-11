(** The union [PullRequestTimelineItem].

An item in a pull request timeline *)

open Graphql_select

type t = Types.pull_request_timeline_item

(** [on_assigned_event sel] is [sel] on the objects of type [AssignedEvent], and [None] on the others. *)
let on_assigned_event (sel : ('a, Types.assigned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AssignedEvent" [ "AssignedEvent" ] sel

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

(** [on_closed_event sel] is [sel] on the objects of type [ClosedEvent], and [None] on the others. *)
let on_closed_event (sel : ('a, Types.closed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ClosedEvent" [ "ClosedEvent" ] sel

(** [on_commit sel] is [sel] on the objects of type [Commit], and [None] on the others. *)
let on_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Commit" [ "Commit" ] sel

(** [on_commit_comment_thread sel] is [sel] on the objects of type [CommitCommentThread], and [None] on the others. *)
let on_commit_comment_thread
    (sel : ('a, Types.commit_comment_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitCommentThread" [ "CommitCommentThread" ] sel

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

(** [on_labeled_event sel] is [sel] on the objects of type [LabeledEvent], and [None] on the others. *)
let on_labeled_event (sel : ('a, Types.labeled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LabeledEvent" [ "LabeledEvent" ] sel

(** [on_locked_event sel] is [sel] on the objects of type [LockedEvent], and [None] on the others. *)
let on_locked_event (sel : ('a, Types.locked_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LockedEvent" [ "LockedEvent" ] sel

(** [on_merged_event sel] is [sel] on the objects of type [MergedEvent], and [None] on the others. *)
let on_merged_event (sel : ('a, Types.merged_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MergedEvent" [ "MergedEvent" ] sel

(** [on_milestoned_event sel] is [sel] on the objects of type [MilestonedEvent], and [None] on the others. *)
let on_milestoned_event (sel : ('a, Types.milestoned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MilestonedEvent" [ "MilestonedEvent" ] sel

(** [on_pull_request_review sel] is [sel] on the objects of type [PullRequestReview], and [None] on the others. *)
let on_pull_request_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReview" [ "PullRequestReview" ] sel

(** [on_pull_request_review_comment sel] is [sel] on the objects of type [PullRequestReviewComment], and [None] on the others. *)
let on_pull_request_review_comment
    (sel : ('a, Types.pull_request_review_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewComment" [ "PullRequestReviewComment" ] sel

(** [on_pull_request_review_thread sel] is [sel] on the objects of type [PullRequestReviewThread], and [None] on the others. *)
let on_pull_request_review_thread
    (sel : ('a, Types.pull_request_review_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewThread" [ "PullRequestReviewThread" ] sel

(** [on_referenced_event sel] is [sel] on the objects of type [ReferencedEvent], and [None] on the others. *)
let on_referenced_event (sel : ('a, Types.referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReferencedEvent" [ "ReferencedEvent" ] sel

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

(** [on_subscribed_event sel] is [sel] on the objects of type [SubscribedEvent], and [None] on the others. *)
let on_subscribed_event (sel : ('a, Types.subscribed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribedEvent" [ "SubscribedEvent" ] sel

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
  Field.on "Comment"
    [ "IssueComment"; "PullRequestReview"; "PullRequestReviewComment" ]
    sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable"
    [ "IssueComment"; "PullRequestReview"; "PullRequestReviewComment" ]
    sel

(** [on_git_object sel] is [sel] on the objects that implement [GitObject], and [None] on the others. *)
let on_git_object (sel : ('a, Types.git_object) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GitObject" [ "Commit" ] sel

(** [on_minimizable sel] is [sel] on the objects that implement [Minimizable], and [None] on the others. *)
let on_minimizable (sel : ('a, Types.minimizable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Minimizable"
    [ "IssueComment"; "PullRequestReview"; "PullRequestReviewComment" ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "AssignedEvent";
      "BaseRefDeletedEvent";
      "BaseRefForcePushedEvent";
      "ClosedEvent";
      "Commit";
      "CommitCommentThread";
      "CrossReferencedEvent";
      "DemilestonedEvent";
      "DeployedEvent";
      "DeploymentEnvironmentChangedEvent";
      "HeadRefDeletedEvent";
      "HeadRefForcePushedEvent";
      "HeadRefRestoredEvent";
      "IssueComment";
      "LabeledEvent";
      "LockedEvent";
      "MergedEvent";
      "MilestonedEvent";
      "PullRequestReview";
      "PullRequestReviewComment";
      "PullRequestReviewThread";
      "ReferencedEvent";
      "RenamedTitleEvent";
      "ReopenedEvent";
      "ReviewDismissedEvent";
      "ReviewRequestRemovedEvent";
      "ReviewRequestedEvent";
      "SubscribedEvent";
      "UnassignedEvent";
      "UnlabeledEvent";
      "UnlockedEvent";
      "UnsubscribedEvent";
      "UserBlockedEvent";
    ]
    sel

(** [on_pinnable sel] is [sel] on the objects that implement [Pinnable], and [None] on the others. *)
let on_pinnable (sel : ('a, Types.pinnable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Pinnable" [ "IssueComment" ] sel

(** [on_reactable sel] is [sel] on the objects that implement [Reactable], and [None] on the others. *)
let on_reactable (sel : ('a, Types.reactable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Reactable"
    [ "IssueComment"; "PullRequestReview"; "PullRequestReviewComment" ]
    sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode"
    [
      "CommitCommentThread";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Commit" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable"
    [
      "ClosedEvent";
      "Commit";
      "CrossReferencedEvent";
      "MergedEvent";
      "ReviewDismissedEvent";
    ]
    sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable"
    [ "IssueComment"; "PullRequestReview"; "PullRequestReviewComment" ]
    sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment"
    [ "IssueComment"; "PullRequestReview"; "PullRequestReviewComment" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(assigned_event : ('a, Types.assigned_event) Selection.t option)
    ?(base_ref_deleted_event :
       ('a, Types.base_ref_deleted_event) Selection.t option)
    ?(base_ref_force_pushed_event :
       ('a, Types.base_ref_force_pushed_event) Selection.t option)
    ?(closed_event : ('a, Types.closed_event) Selection.t option)
    ?(commit : ('a, Types.commit) Selection.t option)
    ?(commit_comment_thread :
       ('a, Types.commit_comment_thread) Selection.t option)
    ?(cross_referenced_event :
       ('a, Types.cross_referenced_event) Selection.t option)
    ?(demilestoned_event : ('a, Types.demilestoned_event) Selection.t option)
    ?(deployed_event : ('a, Types.deployed_event) Selection.t option)
    ?(deployment_environment_changed_event :
       ('a, Types.deployment_environment_changed_event) Selection.t option)
    ?(head_ref_deleted_event :
       ('a, Types.head_ref_deleted_event) Selection.t option)
    ?(head_ref_force_pushed_event :
       ('a, Types.head_ref_force_pushed_event) Selection.t option)
    ?(head_ref_restored_event :
       ('a, Types.head_ref_restored_event) Selection.t option)
    ?(issue_comment : ('a, Types.issue_comment) Selection.t option)
    ?(labeled_event : ('a, Types.labeled_event) Selection.t option)
    ?(locked_event : ('a, Types.locked_event) Selection.t option)
    ?(merged_event : ('a, Types.merged_event) Selection.t option)
    ?(milestoned_event : ('a, Types.milestoned_event) Selection.t option)
    ?(pull_request_review : ('a, Types.pull_request_review) Selection.t option)
    ?(pull_request_review_comment :
       ('a, Types.pull_request_review_comment) Selection.t option)
    ?(pull_request_review_thread :
       ('a, Types.pull_request_review_thread) Selection.t option)
    ?(referenced_event : ('a, Types.referenced_event) Selection.t option)
    ?(renamed_title_event : ('a, Types.renamed_title_event) Selection.t option)
    ?(reopened_event : ('a, Types.reopened_event) Selection.t option)
    ?(review_dismissed_event :
       ('a, Types.review_dismissed_event) Selection.t option)
    ?(review_request_removed_event :
       ('a, Types.review_request_removed_event) Selection.t option)
    ?(review_requested_event :
       ('a, Types.review_requested_event) Selection.t option)
    ?(subscribed_event : ('a, Types.subscribed_event) Selection.t option)
    ?(unassigned_event : ('a, Types.unassigned_event) Selection.t option)
    ?(unlabeled_event : ('a, Types.unlabeled_event) Selection.t option)
    ?(unlocked_event : ('a, Types.unlocked_event) Selection.t option)
    ?(unsubscribed_event : ('a, Types.unsubscribed_event) Selection.t option)
    ?(user_blocked_event : ('a, Types.user_blocked_event) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "AssignedEvent" [ "AssignedEvent" ]) assigned_event;
      Option.map
        (Field.case "BaseRefDeletedEvent" [ "BaseRefDeletedEvent" ])
        base_ref_deleted_event;
      Option.map
        (Field.case "BaseRefForcePushedEvent" [ "BaseRefForcePushedEvent" ])
        base_ref_force_pushed_event;
      Option.map (Field.case "ClosedEvent" [ "ClosedEvent" ]) closed_event;
      Option.map (Field.case "Commit" [ "Commit" ]) commit;
      Option.map
        (Field.case "CommitCommentThread" [ "CommitCommentThread" ])
        commit_comment_thread;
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
        (Field.case "HeadRefDeletedEvent" [ "HeadRefDeletedEvent" ])
        head_ref_deleted_event;
      Option.map
        (Field.case "HeadRefForcePushedEvent" [ "HeadRefForcePushedEvent" ])
        head_ref_force_pushed_event;
      Option.map
        (Field.case "HeadRefRestoredEvent" [ "HeadRefRestoredEvent" ])
        head_ref_restored_event;
      Option.map (Field.case "IssueComment" [ "IssueComment" ]) issue_comment;
      Option.map (Field.case "LabeledEvent" [ "LabeledEvent" ]) labeled_event;
      Option.map (Field.case "LockedEvent" [ "LockedEvent" ]) locked_event;
      Option.map (Field.case "MergedEvent" [ "MergedEvent" ]) merged_event;
      Option.map
        (Field.case "MilestonedEvent" [ "MilestonedEvent" ])
        milestoned_event;
      Option.map
        (Field.case "PullRequestReview" [ "PullRequestReview" ])
        pull_request_review;
      Option.map
        (Field.case "PullRequestReviewComment" [ "PullRequestReviewComment" ])
        pull_request_review_comment;
      Option.map
        (Field.case "PullRequestReviewThread" [ "PullRequestReviewThread" ])
        pull_request_review_thread;
      Option.map
        (Field.case "ReferencedEvent" [ "ReferencedEvent" ])
        referenced_event;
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
        (Field.case "SubscribedEvent" [ "SubscribedEvent" ])
        subscribed_event;
      Option.map
        (Field.case "UnassignedEvent" [ "UnassignedEvent" ])
        unassigned_event;
      Option.map
        (Field.case "UnlabeledEvent" [ "UnlabeledEvent" ])
        unlabeled_event;
      Option.map (Field.case "UnlockedEvent" [ "UnlockedEvent" ]) unlocked_event;
      Option.map
        (Field.case "UnsubscribedEvent" [ "UnsubscribedEvent" ])
        unsubscribed_event;
      Option.map
        (Field.case "UserBlockedEvent" [ "UserBlockedEvent" ])
        user_blocked_event;
    ]
