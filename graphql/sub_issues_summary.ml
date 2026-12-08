(** The object type [SubIssuesSummary].

Summary of the state of an issue's sub-issues *)

open Graphql_select

type t = Types.sub_issues_summary

(** Count of completed sub-issues *)
let completed : (int, t) Selection.t =
  Field.scalar "completed" "Int" Field.(non_null named) Scalar.small_int

(** Percent of sub-issues which are completed *)
let percent_completed : (int, t) Selection.t =
  Field.scalar "percentCompleted" "Int" Field.(non_null named) Scalar.small_int

(** Count of total number of sub-issues *)
let total : (int, t) Selection.t =
  Field.scalar "total" "Int" Field.(non_null named) Scalar.small_int
