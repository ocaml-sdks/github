(** The object type [CreatedPullRequestReviewContribution].

Represents the contribution a user made by leaving a review on a pull request. *)

open Graphql_select

type t = Types.created_pull_request_review_contribution

(** Whether this contribution is associated with a record you do not have access to. For example, your own 'first issue' contribution may have been made on a repository you can no longer access. *)
let is_restricted : (bool, t) Selection.t =
  Field.scalar "isRestricted" "Boolean" Field.(non_null named) Jsont.bool

(** When this contribution was made. *)
let occurred_at : (Ptime.t, t) Selection.t =
  Field.scalar "occurredAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The pull request the user reviewed. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** The review the user left on the pull request. *)
let pull_request_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequestReview" "PullRequestReview" Field.(non_null named) sel

(** The repository containing the pull request that the user reviewed. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this contribution. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this contribution. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** The user who made this contribution. *)
let user (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "user" "User" Field.(non_null named) sel
