(** The object type [ComparisonCommitConnection].

The connection type for Commit. *)

open Graphql_select

type t = Types.comparison_commit_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** The total count of authors and co-authors across all commits. *)
let author_count : (int, t) Selection.t =
  Field.scalar "authorCount" "Int" Field.(non_null named) Scalar.small_int

(** A list of edges. *)
let edges (sel : ('a, Types.commit_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "CommitEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
