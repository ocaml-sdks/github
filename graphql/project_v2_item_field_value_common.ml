(** The interface [ProjectV2ItemFieldValueCommon].

Common fields across different project field value types *)

open Graphql_select

type t = Types.project_v2_item_field_value_common

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who created the item. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The project field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** The Node ID of the ProjectV2ItemFieldValueCommon object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The project item that contains this value. *)
let item (sel : ('a, Types.project_v2_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "item" "ProjectV2Item" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [on_project_v2_item_field_date_value sel] is [sel] on the objects of type [ProjectV2ItemFieldDateValue], and [None] on the others. *)
let on_project_v2_item_field_date_value
    (sel : ('a, Types.project_v2_item_field_date_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldDateValue" [ "ProjectV2ItemFieldDateValue" ] sel

(** [on_project_v2_item_field_iteration_value sel] is [sel] on the objects of type [ProjectV2ItemFieldIterationValue], and [None] on the others. *)
let on_project_v2_item_field_iteration_value
    (sel : ('a, Types.project_v2_item_field_iteration_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldIterationValue"
    [ "ProjectV2ItemFieldIterationValue" ]
    sel

(** [on_project_v2_item_field_multi_select_value sel] is [sel] on the objects of type [ProjectV2ItemFieldMultiSelectValue], and [None] on the others. *)
let on_project_v2_item_field_multi_select_value
    (sel : ('a, Types.project_v2_item_field_multi_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldMultiSelectValue"
    [ "ProjectV2ItemFieldMultiSelectValue" ]
    sel

(** [on_project_v2_item_field_number_value sel] is [sel] on the objects of type [ProjectV2ItemFieldNumberValue], and [None] on the others. *)
let on_project_v2_item_field_number_value
    (sel : ('a, Types.project_v2_item_field_number_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldNumberValue"
    [ "ProjectV2ItemFieldNumberValue" ]
    sel

(** [on_project_v2_item_field_single_select_value sel] is [sel] on the objects of type [ProjectV2ItemFieldSingleSelectValue], and [None] on the others. *)
let on_project_v2_item_field_single_select_value
    (sel : ('a, Types.project_v2_item_field_single_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldSingleSelectValue"
    [ "ProjectV2ItemFieldSingleSelectValue" ]
    sel

(** [on_project_v2_item_field_text_value sel] is [sel] on the objects of type [ProjectV2ItemFieldTextValue], and [None] on the others. *)
let on_project_v2_item_field_text_value
    (sel : ('a, Types.project_v2_item_field_text_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldTextValue" [ "ProjectV2ItemFieldTextValue" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "ProjectV2ItemFieldDateValue";
      "ProjectV2ItemFieldIterationValue";
      "ProjectV2ItemFieldMultiSelectValue";
      "ProjectV2ItemFieldNumberValue";
      "ProjectV2ItemFieldSingleSelectValue";
      "ProjectV2ItemFieldTextValue";
    ]
    sel
