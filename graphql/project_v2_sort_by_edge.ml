(** The object type [ProjectV2SortByEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.project_v2_sort_by_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.project_v2_sort_by) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "ProjectV2SortBy" Field.named sel
