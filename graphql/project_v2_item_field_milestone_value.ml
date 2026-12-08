(** The object type [ProjectV2ItemFieldMilestoneValue].

The value of a milestone field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_milestone_value

(** The field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** Milestone value of a field *)
let milestone (sel : ('a, Types.milestone) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "milestone" "Milestone" Field.named sel
