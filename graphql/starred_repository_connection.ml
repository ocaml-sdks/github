(** The object type [StarredRepositoryConnection].

The connection type for Repository. *)

open Graphql_select

type t = Types.starred_repository_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.starred_repository_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "StarredRepositoryEdge" Field.(list named) sel

(** Is the list of stars for this user truncated? This is true for users that have many stars. *)
let is_over_limit : (bool, t) Selection.t =
  Field.scalar "isOverLimit" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
