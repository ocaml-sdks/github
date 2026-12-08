(** The interface [RepositoryNode].

Represents a object that belongs to a repository. *)

open Graphql_select

type t = Types.repository_node

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** [on_commit_comment sel] is [sel] on the objects of type [CommitComment], and [None] on the others. *)
let on_commit_comment (sel : ('a, Types.commit_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitComment" [ "CommitComment" ] sel

(** [on_commit_comment_thread sel] is [sel] on the objects of type [CommitCommentThread], and [None] on the others. *)
let on_commit_comment_thread
    (sel : ('a, Types.commit_comment_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitCommentThread" [ "CommitCommentThread" ] sel

(** [on_dependabot_update sel] is [sel] on the objects of type [DependabotUpdate], and [None] on the others. *)
let on_dependabot_update (sel : ('a, Types.dependabot_update) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DependabotUpdate" [ "DependabotUpdate" ] sel

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_discussion_category sel] is [sel] on the objects of type [DiscussionCategory], and [None] on the others. *)
let on_discussion_category (sel : ('a, Types.discussion_category) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionCategory" [ "DiscussionCategory" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_issue_comment sel] is [sel] on the objects of type [IssueComment], and [None] on the others. *)
let on_issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueComment" [ "IssueComment" ] sel

(** [on_pinned_discussion sel] is [sel] on the objects of type [PinnedDiscussion], and [None] on the others. *)
let on_pinned_discussion (sel : ('a, Types.pinned_discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PinnedDiscussion" [ "PinnedDiscussion" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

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

(** [on_pull_request_review_comment sel] is [sel] on the objects of type [PullRequestReviewComment], and [None] on the others. *)
let on_pull_request_review_comment
    (sel : ('a, Types.pull_request_review_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewComment" [ "PullRequestReviewComment" ] sel

(** [on_repository_vulnerability_alert sel] is [sel] on the objects of type [RepositoryVulnerabilityAlert], and [None] on the others. *)
let on_repository_vulnerability_alert
    (sel : ('a, Types.repository_vulnerability_alert) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryVulnerabilityAlert" [ "RepositoryVulnerabilityAlert" ] sel
