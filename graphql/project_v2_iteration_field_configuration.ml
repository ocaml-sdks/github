(** The object type [ProjectV2IterationFieldConfiguration].

Iteration field configuration for a project. *)

open Graphql_select

type t = Types.project_v2_iteration_field_configuration

(** The iteration's completed iterations *)
let completed_iterations
    (sel : ('a, Types.project_v2_iteration_field_iteration) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "completedIterations" "ProjectV2IterationFieldIteration"
    Field.(non_null (list (non_null named)))
    sel

(** The iteration's duration in days *)
let duration : (int, t) Selection.t =
  Field.scalar "duration" "Int" Field.(non_null named) Scalar.small_int

(** The iteration's iterations *)
let iterations
    (sel : ('a, Types.project_v2_iteration_field_iteration) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "iterations" "ProjectV2IterationFieldIteration"
    Field.(non_null (list (non_null named)))
    sel

(** The iteration's start day of the week *)
let start_day : (int, t) Selection.t =
  Field.scalar "startDay" "Int" Field.(non_null named) Scalar.small_int
