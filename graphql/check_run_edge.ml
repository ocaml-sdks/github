(** The object type [CheckRunEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.check_run_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.check_run) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "node" "CheckRun" Field.named sel
