(** The object type [PinnedIssueComment].

A comment pinned to an Issue. *)

open Graphql_select

type t = Types.pinned_issue_comment

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the PinnedIssueComment object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The issue that this comment belongs to. *)
let issue (sel : ('a, Types.issue) Selection.t) : ('a, t) Selection.t =
  Field.obj "issue" "Issue" Field.(non_null named) sel

(** The comment that was pinned. *)
let issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "issueComment" "IssueComment" Field.(non_null named) sel

(** Identifies when the comment was pinned. *)
let pinned_at : (Ptime.t, t) Selection.t =
  Field.scalar "pinnedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor that pinned this comment. *)
let pinned_by (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "pinnedBy" "Actor" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [PinnedIssueComment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PinnedIssueComment" sel ids
