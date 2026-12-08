(** The object type [WorkflowRunEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.workflow_run_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.workflow_run) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "WorkflowRun" Field.named sel
