(** The interface [Contribution].

Represents a contribution a user made on GitHub, such as opening an issue. *)

open Graphql_select

type t = Types.contribution

(** Whether this contribution is associated with a record you do not have access to. For example, your own 'first issue' contribution may have been made on a repository you can no longer access. *)
let is_restricted : (bool, t) Selection.t =
  Field.scalar "isRestricted" "Boolean" Field.(non_null named) Jsont.bool

(** When this contribution was made. *)
let occurred_at : (Ptime.t, t) Selection.t =
  Field.scalar "occurredAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP path for this contribution. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this contribution. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** The user who made this contribution. *)
let user (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "user" "User" Field.(non_null named) sel

(** [on_created_commit_contribution sel] is [sel] on the objects of type [CreatedCommitContribution], and [None] on the others. *)
let on_created_commit_contribution
    (sel : ('a, Types.created_commit_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CreatedCommitContribution" [ "CreatedCommitContribution" ] sel

(** [on_created_issue_contribution sel] is [sel] on the objects of type [CreatedIssueContribution], and [None] on the others. *)
let on_created_issue_contribution
    (sel : ('a, Types.created_issue_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CreatedIssueContribution" [ "CreatedIssueContribution" ] sel

(** [on_created_pull_request_contribution sel] is [sel] on the objects of type [CreatedPullRequestContribution], and [None] on the others. *)
let on_created_pull_request_contribution
    (sel : ('a, Types.created_pull_request_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CreatedPullRequestContribution"
    [ "CreatedPullRequestContribution" ]
    sel

(** [on_created_pull_request_review_contribution sel] is [sel] on the objects of type [CreatedPullRequestReviewContribution], and [None] on the others. *)
let on_created_pull_request_review_contribution
    (sel : ('a, Types.created_pull_request_review_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CreatedPullRequestReviewContribution"
    [ "CreatedPullRequestReviewContribution" ]
    sel

(** [on_created_repository_contribution sel] is [sel] on the objects of type [CreatedRepositoryContribution], and [None] on the others. *)
let on_created_repository_contribution
    (sel : ('a, Types.created_repository_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CreatedRepositoryContribution"
    [ "CreatedRepositoryContribution" ]
    sel

(** [on_joined_git_hub_contribution sel] is [sel] on the objects of type [JoinedGitHubContribution], and [None] on the others. *)
let on_joined_git_hub_contribution
    (sel : ('a, Types.joined_git_hub_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "JoinedGitHubContribution" [ "JoinedGitHubContribution" ] sel

(** [on_restricted_contribution sel] is [sel] on the objects of type [RestrictedContribution], and [None] on the others. *)
let on_restricted_contribution
    (sel : ('a, Types.restricted_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RestrictedContribution" [ "RestrictedContribution" ] sel
