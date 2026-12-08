(** The object type [CheckRunStateCount].

Represents a count of the state of a check run. *)

open Graphql_select

type t = Types.check_run_state_count

(** The number of check runs with this state. *)
let count : (int, t) Selection.t =
  Field.scalar "count" "Int" Field.(non_null named) Scalar.small_int

(** The state of a check run. *)
let state : (Types.check_run_state, t) Selection.t =
  Field.scalar "state" "CheckRunState"
    Field.(non_null named)
    Check_run_state.jsont
