(** The object type [CheckStep].

A single check step. *)

open Graphql_select

type t = Types.check_step

(** Identifies the date and time when the check step was completed. *)
let completed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "completedAt" "DateTime" Field.named Scalar.date_time

(** The conclusion of the check step. *)
let conclusion : (Types.check_conclusion_state option, t) Selection.t =
  Field.scalar "conclusion" "CheckConclusionState" Field.named
    Check_conclusion_state.jsont

(** A reference for the check step on the integrator's system. *)
let external_id : (string option, t) Selection.t =
  Field.scalar "externalId" "String" Field.named Jsont.string

(** The step's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The index of the step in the list of steps of the parent check run. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** Number of seconds to completion. *)
let seconds_to_completion : (int option, t) Selection.t =
  Field.scalar "secondsToCompletion" "Int" Field.named Scalar.small_int

(** Identifies the date and time when the check step was started. *)
let started_at : (Ptime.t option, t) Selection.t =
  Field.scalar "startedAt" "DateTime" Field.named Scalar.date_time

(** The current status of the check step. *)
let status : (Types.check_status_state, t) Selection.t =
  Field.scalar "status" "CheckStatusState"
    Field.(non_null named)
    Check_status_state.jsont
