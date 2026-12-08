(** The object type [TeamRepositoryConnection].

The connection type for Repository. *)

open Graphql_select

type t = Types.team_repository_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.team_repository_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "TeamRepositoryEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
