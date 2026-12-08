(** The object type [ProjectV2ItemFieldValueConnection].

The connection type for ProjectV2ItemFieldValue. *)

open Graphql_select

type t = Types.project_v2_item_field_value_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.project_v2_item_field_value_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "ProjectV2ItemFieldValueEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
