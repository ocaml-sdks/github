(** The object type [PullRequestReviewThread].

A threaded list of comments for a given pull request. *)

open Graphql_select

type t = Types.pull_request_review_thread

(** A list of pull request comments associated with the thread.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [skip]: Skips the first {e n} elements in the list.}} *)
let comments ?after ?before ?first ?last ?skip
    (sel : ('a, Types.pull_request_review_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "comments" "PullRequestReviewCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "skip" "Int" Scalar.small_int skip;
      ]
    sel

(** The side of the diff on which this thread was placed. *)
let diff_side : (Types.diff_side, t) Selection.t =
  Field.scalar "diffSide" "DiffSide" Field.(non_null named) Diff_side.jsont

(** The Node ID of the PullRequestReviewThread object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether or not the thread has been collapsed (resolved) *)
let is_collapsed : (bool, t) Selection.t =
  Field.scalar "isCollapsed" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether this thread was outdated by newer changes. *)
let is_outdated : (bool, t) Selection.t =
  Field.scalar "isOutdated" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this thread has been resolved *)
let is_resolved : (bool, t) Selection.t =
  Field.scalar "isResolved" "Boolean" Field.(non_null named) Jsont.bool

(** The line in the file to which this thread refers *)
let line : (int option, t) Selection.t =
  Field.scalar "line" "Int" Field.named Scalar.small_int

(** The original line in the file to which this thread refers. *)
let original_line : (int option, t) Selection.t =
  Field.scalar "originalLine" "Int" Field.named Scalar.small_int

(** The original start line in the file to which this thread refers (multi-line only). *)
let original_start_line : (int option, t) Selection.t =
  Field.scalar "originalStartLine" "Int" Field.named Scalar.small_int

(** Identifies the file path of this thread. *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** Identifies the pull request associated with this thread. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** Identifies the repository associated with this thread. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The reason this thread was resolved, if one was recorded. Currently only Copilot code review threads record a reason. *)
let resolution_reason :
    (Types.pull_request_review_thread_resolution_reason option, t) Selection.t =
  Field.scalar "resolutionReason" "PullRequestReviewThreadResolutionReason"
    Field.named Pull_request_review_thread_resolution_reason.jsont

(** The user who resolved this thread *)
let resolved_by (sel : ('a, Types.user) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "resolvedBy" "User" Field.named sel

(** The side of the diff that the first line of the thread starts on (multi-line only) *)
let start_diff_side : (Types.diff_side option, t) Selection.t =
  Field.scalar "startDiffSide" "DiffSide" Field.named Diff_side.jsont

(** The start line in the file to which this thread refers (multi-line only) *)
let start_line : (int option, t) Selection.t =
  Field.scalar "startLine" "Int" Field.named Scalar.small_int

(** The level at which the comments in the corresponding thread are targeted, can be a diff line or a file *)
let subject_type :
    (Types.pull_request_review_thread_subject_type, t) Selection.t =
  Field.scalar "subjectType" "PullRequestReviewThreadSubjectType"
    Field.(non_null named)
    Pull_request_review_thread_subject_type.jsont

(** Indicates whether the current viewer can reply to this thread. *)
let viewer_can_reply : (bool, t) Selection.t =
  Field.scalar "viewerCanReply" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the viewer can resolve this thread *)
let viewer_can_resolve : (bool, t) Selection.t =
  Field.scalar "viewerCanResolve" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the viewer can unresolve this thread *)
let viewer_can_unresolve : (bool, t) Selection.t =
  Field.scalar "viewerCanUnresolve" "Boolean" Field.(non_null named) Jsont.bool

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [skip]: Skips the first {e n} elements in the list.}} *)
let comments_paged ?after ?first ?skip
    (sel : ('a, Types.pull_request_review_comment) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequestReviewThread"
    (fun after -> comments ?after ?first ?skip (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [PullRequestReviewThread] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PullRequestReviewThread" sel ids
