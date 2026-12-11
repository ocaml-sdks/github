(** The interface [Minimizable].

Entities that can be minimized. *)

open Graphql_select

type t = Types.minimizable

(** Returns whether or not a comment has been minimized. *)
let is_minimized : (bool, t) Selection.t =
  Field.scalar "isMinimized" "Boolean" Field.(non_null named) Jsont.bool

(** Returns why the comment was minimized. One of [abuse], [off-topic], [outdated], [resolved], [duplicate], [spam], and [low-quality]. Note that the case and formatting of these values differs from the inputs to the [MinimizeComment] mutation. *)
let minimized_reason : (string option, t) Selection.t =
  Field.scalar "minimizedReason" "String" Field.named Jsont.string

(** Check if the current viewer can minimize this object. *)
let viewer_can_minimize : (bool, t) Selection.t =
  Field.scalar "viewerCanMinimize" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can unminimize this object. *)
let viewer_can_unminimize : (bool, t) Selection.t =
  Field.scalar "viewerCanUnminimize" "Boolean" Field.(non_null named) Jsont.bool

(** [on_commit_comment sel] is [sel] on the objects of type [CommitComment], and [None] on the others. *)
let on_commit_comment (sel : ('a, Types.commit_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitComment" [ "CommitComment" ] sel

(** [on_discussion_comment sel] is [sel] on the objects of type [DiscussionComment], and [None] on the others. *)
let on_discussion_comment (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionComment" [ "DiscussionComment" ] sel

(** [on_gist_comment sel] is [sel] on the objects of type [GistComment], and [None] on the others. *)
let on_gist_comment (sel : ('a, Types.gist_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GistComment" [ "GistComment" ] sel

(** [on_issue_comment sel] is [sel] on the objects of type [IssueComment], and [None] on the others. *)
let on_issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueComment" [ "IssueComment" ] sel

(** [on_pull_request_review sel] is [sel] on the objects of type [PullRequestReview], and [None] on the others. *)
let on_pull_request_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReview" [ "PullRequestReview" ] sel

(** [on_pull_request_review_comment sel] is [sel] on the objects of type [PullRequestReviewComment], and [None] on the others. *)
let on_pull_request_review_comment
    (sel : ('a, Types.pull_request_review_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewComment" [ "PullRequestReviewComment" ] sel

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment"
    [
      "CommitComment";
      "DiscussionComment";
      "GistComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable"
    [
      "CommitComment";
      "DiscussionComment";
      "GistComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "CommitComment";
      "DiscussionComment";
      "GistComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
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
    [
      "CommitComment";
      "DiscussionComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode"
    [
      "CommitComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable"
    [
      "CommitComment";
      "DiscussionComment";
      "GistComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment"
    [
      "CommitComment";
      "DiscussionComment";
      "GistComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_votable sel] is [sel] on the objects that implement [Votable], and [None] on the others. *)
let on_votable (sel : ('a, Types.votable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Votable" [ "DiscussionComment" ] sel
