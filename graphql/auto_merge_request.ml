(** The object type [AutoMergeRequest].

Represents an auto-merge request for a pull request *)

open Graphql_select

type t = Types.auto_merge_request

(** The email address of the author of this auto-merge request. *)
let author_email : (string option, t) Selection.t =
  Field.scalar "authorEmail" "String" Field.named Jsont.string

(** The commit message of the auto-merge request. If a merge queue is required by the base branch, this value will be set by the merge queue when merging. *)
let commit_body : (string option, t) Selection.t =
  Field.scalar "commitBody" "String" Field.named Jsont.string

(** The commit title of the auto-merge request. If a merge queue is required by the base branch, this value will be set by the merge queue when merging *)
let commit_headline : (string option, t) Selection.t =
  Field.scalar "commitHeadline" "String" Field.named Jsont.string

(** When was this auto-merge request was enabled. *)
let enabled_at : (Ptime.t option, t) Selection.t =
  Field.scalar "enabledAt" "DateTime" Field.named Scalar.date_time

(** The actor who created the auto-merge request. *)
let enabled_by (sel : ('a, Types.actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "enabledBy" "Actor" Field.named sel

(** The merge method of the auto-merge request. If a merge queue is required by the base branch, this value will be set by the merge queue when merging. *)
let merge_method : (Types.pull_request_merge_method, t) Selection.t =
  Field.scalar "mergeMethod" "PullRequestMergeMethod"
    Field.(non_null named)
    Pull_request_merge_method.jsont

(** The pull request that this auto-merge request is set against. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel
