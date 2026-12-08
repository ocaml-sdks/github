(** The object type [IssueFieldTimelineOption].

Represents a selected option for a timeline issue field event. *)

open Graphql_select

type t = Types.issue_field_timeline_option

(** The option color. *)
let color : (string option, t) Selection.t =
  Field.scalar "color" "String" Field.named Jsont.string

(** The option name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
