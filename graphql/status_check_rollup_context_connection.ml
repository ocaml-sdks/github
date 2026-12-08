(** The object type [StatusCheckRollupContextConnection].

The connection type for StatusCheckRollupContext. *)

open Graphql_select

type t = Types.status_check_rollup_context_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** The number of check runs in this rollup. *)
let check_run_count : (int, t) Selection.t =
  Field.scalar "checkRunCount" "Int" Field.(non_null named) Scalar.small_int

(** Counts of check runs by state. *)
let check_run_counts_by_state
    (sel : ('a, Types.check_run_state_count) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "checkRunCountsByState" "CheckRunStateCount"
    Field.(list (non_null named))
    sel

(** A list of edges. *)
let edges (sel : ('a, Types.status_check_rollup_context_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "StatusCheckRollupContextEdge" Field.(list named) sel

(** The number of status contexts in this rollup. *)
let status_context_count : (int, t) Selection.t =
  Field.scalar "statusContextCount" "Int"
    Field.(non_null named)
    Scalar.small_int

(** Counts of status contexts by state. *)
let status_context_counts_by_state
    (sel : ('a, Types.status_context_state_count) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "statusContextCountsByState" "StatusContextStateCount"
    Field.(list (non_null named))
    sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
