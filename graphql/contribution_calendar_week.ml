(** The object type [ContributionCalendarWeek].

A week of contributions in a user's contribution graph. *)

open Graphql_select

type t = Types.contribution_calendar_week

(** The days of contributions in this week. *)
let contribution_days (sel : ('a, Types.contribution_calendar_day) Selection.t)
    : ('a list, t) Selection.t =
  Field.obj "contributionDays" "ContributionCalendarDay"
    Field.(non_null (list (non_null named)))
    sel

(** The date of the earliest square in this week. *)
let first_day : (Ptime.date, t) Selection.t =
  Field.scalar "firstDay" "Date" Field.(non_null named) Scalar.date
