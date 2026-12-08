(** The object type [ContributionCalendarMonth].

A month of contributions in a user's contribution graph. *)

open Graphql_select

type t = Types.contribution_calendar_month

(** The date of the first day of this month. *)
let first_day : (Ptime.date, t) Selection.t =
  Field.scalar "firstDay" "Date" Field.(non_null named) Scalar.date

(** The name of the month. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** How many weeks started in this month. *)
let total_weeks : (int, t) Selection.t =
  Field.scalar "totalWeeks" "Int" Field.(non_null named) Scalar.small_int

(** The year the month occurred in. *)
let year : (int, t) Selection.t =
  Field.scalar "year" "Int" Field.(non_null named) Scalar.small_int
