(** The interface [Deletable].

Entities that can be deleted. *)

open Graphql_select

type t = Types.deletable

(** Check if the current viewer can delete this object. *)
let viewer_can_delete : (bool, t) Selection.t =
  Field.scalar "viewerCanDelete" "Boolean" Field.(non_null named) Jsont.bool

(** [on_commit_comment sel] is [sel] on the objects of type [CommitComment], and [None] on the others. *)
let on_commit_comment (sel : ('a, Types.commit_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitComment" [ "CommitComment" ] sel

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_discussion_comment sel] is [sel] on the objects of type [DiscussionComment], and [None] on the others. *)
let on_discussion_comment (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionComment" [ "DiscussionComment" ] sel

(** [on_gist_comment sel] is [sel] on the objects of type [GistComment], and [None] on the others. *)
let on_gist_comment (sel : ('a, Types.gist_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GistComment" [ "GistComment" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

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
