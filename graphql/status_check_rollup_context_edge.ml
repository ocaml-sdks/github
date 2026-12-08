(** The object type [StatusCheckRollupContextEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.status_check_rollup_context_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.status_check_rollup_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "StatusCheckRollupContext" Field.named sel
