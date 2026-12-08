(** The object type [StatusContextStateCount].

Represents a count of the state of a status context. *)

open Graphql_select

type t = Types.status_context_state_count

(** The number of statuses with this state. *)
let count : (int, t) Selection.t =
  Field.scalar "count" "Int" Field.(non_null named) Scalar.small_int

(** The state of a status context. *)
let state : (Types.status_state, t) Selection.t =
  Field.scalar "state" "StatusState" Field.(non_null named) Status_state.jsont
