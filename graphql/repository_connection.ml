(** The object type [RepositoryConnection].

A list of repositories owned by the subject. *)

open Graphql_select

type t = Types.repository_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.repository_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "RepositoryEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int

(** The total size in kilobytes of all repositories in the connection. Value will never be larger than max 32-bit signed integer. *)
let total_disk_usage : (int64, t) Selection.t =
  Field.scalar "totalDiskUsage" "Int" Field.(non_null named) Scalar.int
