(** The object type [PinnedIssue].

A Pinned Issue is a issue pinned to a repository's index page. *)

open Graphql_select

type t = Types.pinned_issue

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the PinnedIssue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The issue that was pinned. *)
let issue (sel : ('a, Types.issue) Selection.t) : ('a, t) Selection.t =
  Field.obj "issue" "Issue" Field.(non_null named) sel

(** The actor that pinned this issue. *)
let pinned_by (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "pinnedBy" "Actor" Field.(non_null named) sel

(** The repository that this issue was pinned to. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [PinnedIssue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PinnedIssue" sel ids
