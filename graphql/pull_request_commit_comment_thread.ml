(** The object type [PullRequestCommitCommentThread].

Represents a commit comment thread part of a pull request. *)

open Graphql_select

type t = Types.pull_request_commit_comment_thread

(** The comments that exist in this thread.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let comments ?after ?before ?first ?last
    (sel : ('a, Types.commit_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "comments" "CommitCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The commit the comments were made on. *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a, t) Selection.t =
  Field.obj "commit" "Commit" Field.(non_null named) sel

(** The Node ID of the PullRequestCommitCommentThread object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The file the comments were made on. *)
let path : (string option, t) Selection.t =
  Field.scalar "path" "String" Field.named Jsont.string

(** The position in the diff for the commit that the comment was made on. *)
let position : (int option, t) Selection.t =
  Field.scalar "position" "Int" Field.named Scalar.small_int

(** The pull request this commit comment thread belongs to *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let comments_paged ?after ?first (sel : ('a, Types.commit_comment) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequestCommitCommentThread"
    (fun after -> comments ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [PullRequestCommitCommentThread] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PullRequestCommitCommentThread" sel ids
