(** The object type [IssueDependenciesSummary].

Summary of the state of an issue's dependencies *)

open Graphql_select

type t = Types.issue_dependencies_summary

(** Count of issues this issue is blocked by *)
let blocked_by : (int, t) Selection.t =
  Field.scalar "blockedBy" "Int" Field.(non_null named) Scalar.small_int

(** Count of issues this issue is blocking *)
let blocking : (int, t) Selection.t =
  Field.scalar "blocking" "Int" Field.(non_null named) Scalar.small_int

(** Total count of issues this issue is blocked by (open and closed) *)
let total_blocked_by : (int, t) Selection.t =
  Field.scalar "totalBlockedBy" "Int" Field.(non_null named) Scalar.small_int

(** Total count of issues this issue is blocking (open and closed) *)
let total_blocking : (int, t) Selection.t =
  Field.scalar "totalBlocking" "Int" Field.(non_null named) Scalar.small_int
