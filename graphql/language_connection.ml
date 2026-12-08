(** The object type [LanguageConnection].

A list of languages associated with the parent. *)

open Graphql_select

type t = Types.language_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.language_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "LanguageEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int

(** The total size in bytes of files written in that language. *)
let total_size : (int64, t) Selection.t =
  Field.scalar "totalSize" "Int" Field.(non_null named) Scalar.int
