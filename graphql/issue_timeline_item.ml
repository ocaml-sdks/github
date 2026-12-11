(** The union [IssueTimelineItem].

An item in an issue timeline *)

open Graphql_select

type t = Types.issue_timeline_item

(** [on_assigned_event sel] is [sel] on the objects of type [AssignedEvent], and [None] on the others. *)
let on_assigned_event (sel : ('a, Types.assigned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AssignedEvent" [ "AssignedEvent" ] sel

(** [on_closed_event sel] is [sel] on the objects of type [ClosedEvent], and [None] on the others. *)
let on_closed_event (sel : ('a, Types.closed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ClosedEvent" [ "ClosedEvent" ] sel

(** [on_commit sel] is [sel] on the objects of type [Commit], and [None] on the others. *)
let on_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Commit" [ "Commit" ] sel

(** [on_cross_referenced_event sel] is [sel] on the objects of type [CrossReferencedEvent], and [None] on the others. *)
let on_cross_referenced_event
    (sel : ('a, Types.cross_referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CrossReferencedEvent" [ "CrossReferencedEvent" ] sel

(** [on_demilestoned_event sel] is [sel] on the objects of type [DemilestonedEvent], and [None] on the others. *)
let on_demilestoned_event (sel : ('a, Types.demilestoned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DemilestonedEvent" [ "DemilestonedEvent" ] sel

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

(** [on_milestoned_event sel] is [sel] on the objects of type [MilestonedEvent], and [None] on the others. *)
let on_milestoned_event (sel : ('a, Types.milestoned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MilestonedEvent" [ "MilestonedEvent" ] sel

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

(** [on_git_object sel] is [sel] on the objects that implement [GitObject], and [None] on the others. *)
let on_git_object (sel : ('a, Types.git_object) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GitObject" [ "Commit" ] sel

(** [on_minimizable sel] is [sel] on the objects that implement [Minimizable], and [None] on the others. *)
let on_minimizable (sel : ('a, Types.minimizable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Minimizable" [ "IssueComment" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "AssignedEvent";
      "ClosedEvent";
      "Commit";
      "CrossReferencedEvent";
      "DemilestonedEvent";
      "IssueComment";
      "LabeledEvent";
      "LockedEvent";
      "MilestonedEvent";
      "ReferencedEvent";
      "RenamedTitleEvent";
      "ReopenedEvent";
      "SubscribedEvent";
      "TransferredEvent";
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
  Field.on "Reactable" [ "IssueComment" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode" [ "IssueComment" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Commit" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable"
    [ "ClosedEvent"; "Commit"; "CrossReferencedEvent" ]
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
let cases ?(assigned_event : ('a, Types.assigned_event) Selection.t option)
    ?(closed_event : ('a, Types.closed_event) Selection.t option)
    ?(commit : ('a, Types.commit) Selection.t option)
    ?(cross_referenced_event :
       ('a, Types.cross_referenced_event) Selection.t option)
    ?(demilestoned_event : ('a, Types.demilestoned_event) Selection.t option)
    ?(issue_comment : ('a, Types.issue_comment) Selection.t option)
    ?(labeled_event : ('a, Types.labeled_event) Selection.t option)
    ?(locked_event : ('a, Types.locked_event) Selection.t option)
    ?(milestoned_event : ('a, Types.milestoned_event) Selection.t option)
    ?(referenced_event : ('a, Types.referenced_event) Selection.t option)
    ?(renamed_title_event : ('a, Types.renamed_title_event) Selection.t option)
    ?(reopened_event : ('a, Types.reopened_event) Selection.t option)
    ?(subscribed_event : ('a, Types.subscribed_event) Selection.t option)
    ?(transferred_event : ('a, Types.transferred_event) Selection.t option)
    ?(unassigned_event : ('a, Types.unassigned_event) Selection.t option)
    ?(unlabeled_event : ('a, Types.unlabeled_event) Selection.t option)
    ?(unlocked_event : ('a, Types.unlocked_event) Selection.t option)
    ?(unsubscribed_event : ('a, Types.unsubscribed_event) Selection.t option)
    ?(user_blocked_event : ('a, Types.user_blocked_event) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "AssignedEvent" [ "AssignedEvent" ]) assigned_event;
      Option.map (Field.case "ClosedEvent" [ "ClosedEvent" ]) closed_event;
      Option.map (Field.case "Commit" [ "Commit" ]) commit;
      Option.map
        (Field.case "CrossReferencedEvent" [ "CrossReferencedEvent" ])
        cross_referenced_event;
      Option.map
        (Field.case "DemilestonedEvent" [ "DemilestonedEvent" ])
        demilestoned_event;
      Option.map (Field.case "IssueComment" [ "IssueComment" ]) issue_comment;
      Option.map (Field.case "LabeledEvent" [ "LabeledEvent" ]) labeled_event;
      Option.map (Field.case "LockedEvent" [ "LockedEvent" ]) locked_event;
      Option.map
        (Field.case "MilestonedEvent" [ "MilestonedEvent" ])
        milestoned_event;
      Option.map
        (Field.case "ReferencedEvent" [ "ReferencedEvent" ])
        referenced_event;
      Option.map
        (Field.case "RenamedTitleEvent" [ "RenamedTitleEvent" ])
        renamed_title_event;
      Option.map (Field.case "ReopenedEvent" [ "ReopenedEvent" ]) reopened_event;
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
        (Field.case "UnsubscribedEvent" [ "UnsubscribedEvent" ])
        unsubscribed_event;
      Option.map
        (Field.case "UserBlockedEvent" [ "UserBlockedEvent" ])
        user_blocked_event;
    ]
