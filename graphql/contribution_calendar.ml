(** The object type [ContributionCalendar].

A calendar of contributions made on GitHub by a user. *)

open Graphql_select

type t = Types.contribution_calendar

(** A list of hex color codes used in this calendar. The darker the color, the more contributions it represents. *)
let colors : (string list, t) Selection.t =
  Field.scalar "colors" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** Determine if the color set was chosen because it's currently Halloween. *)
let is_halloween : (bool, t) Selection.t =
  Field.scalar "isHalloween" "Boolean" Field.(non_null named) Jsont.bool

(** A list of the months of contributions in this calendar. *)
let months (sel : ('a, Types.contribution_calendar_month) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "months" "ContributionCalendarMonth"
    Field.(non_null (list (non_null named)))
    sel

(** The count of total contributions in the calendar. *)
let total_contributions : (int, t) Selection.t =
  Field.scalar "totalContributions" "Int"
    Field.(non_null named)
    Scalar.small_int

(** A list of the weeks of contributions in this calendar. *)
let weeks (sel : ('a, Types.contribution_calendar_week) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "weeks" "ContributionCalendarWeek"
    Field.(non_null (list (non_null named)))
    sel
