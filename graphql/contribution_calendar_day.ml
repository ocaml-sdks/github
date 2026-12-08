(** The object type [ContributionCalendarDay].

Represents a single day of contributions on GitHub by a user. *)

open Graphql_select

type t = Types.contribution_calendar_day

(** The hex color code that represents how many contributions were made on this day compared to others in the calendar. *)
let color : (string, t) Selection.t =
  Field.scalar "color" "String" Field.(non_null named) Jsont.string

(** How many contributions were made by the user on this day. *)
let contribution_count : (int, t) Selection.t =
  Field.scalar "contributionCount" "Int" Field.(non_null named) Scalar.small_int

(** Indication of contributions, relative to other days. Can be used to indicate which color to represent this day on a calendar. *)
let contribution_level : (Types.contribution_level, t) Selection.t =
  Field.scalar "contributionLevel" "ContributionLevel"
    Field.(non_null named)
    Contribution_level.jsont

(** The day this square represents. *)
let date : (Ptime.date, t) Selection.t =
  Field.scalar "date" "Date" Field.(non_null named) Scalar.date

(** A number representing which day of the week this square represents, e.g., 1 is Monday. *)
let weekday : (int, t) Selection.t =
  Field.scalar "weekday" "Int" Field.(non_null named) Scalar.small_int
