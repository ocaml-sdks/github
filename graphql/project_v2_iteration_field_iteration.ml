(** The object type [ProjectV2IterationFieldIteration].

Iteration field iteration settings for a project. *)

open Graphql_select

type t = Types.project_v2_iteration_field_iteration

(** The iteration's duration in days *)
let duration : (int, t) Selection.t =
  Field.scalar "duration" "Int" Field.(non_null named) Scalar.small_int

(** The iteration's ID. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string

(** The iteration's start date *)
let start_date : (Ptime.date, t) Selection.t =
  Field.scalar "startDate" "Date" Field.(non_null named) Scalar.date

(** The iteration's title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The iteration's html title. *)
let title_html : (string, t) Selection.t =
  Field.scalar "titleHTML" "String" Field.(non_null named) Jsont.string
