(** The interface [ProjectV2FieldCommon].

Common fields across different project field types *)

open Graphql_select

type t = Types.project_v2_field_common

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The field's type. *)
let data_type : (Types.project_v2_field_type, t) Selection.t =
  Field.scalar "dataType" "ProjectV2FieldType"
    Field.(non_null named)
    Project_v2_field_type.jsont

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the ProjectV2FieldCommon object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Returns true if this field is associated with an issue field *)
let is_issue_field : (bool, t) Selection.t =
  Field.scalar "isIssueField" "Boolean" Field.(non_null named) Jsont.bool

(** The project field's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The project that contains this field. *)
let project (sel : ('a, Types.project_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [on_project_v2_field sel] is [sel] on the objects of type [ProjectV2Field], and [None] on the others. *)
let on_project_v2_field (sel : ('a, Types.project_v2_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Field" [ "ProjectV2Field" ] sel

(** [on_project_v2_iteration_field sel] is [sel] on the objects of type [ProjectV2IterationField], and [None] on the others. *)
let on_project_v2_iteration_field
    (sel : ('a, Types.project_v2_iteration_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2IterationField" [ "ProjectV2IterationField" ] sel

(** [on_project_v2_multi_select_field sel] is [sel] on the objects of type [ProjectV2MultiSelectField], and [None] on the others. *)
let on_project_v2_multi_select_field
    (sel : ('a, Types.project_v2_multi_select_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2MultiSelectField" [ "ProjectV2MultiSelectField" ] sel

(** [on_project_v2_single_select_field sel] is [sel] on the objects of type [ProjectV2SingleSelectField], and [None] on the others. *)
let on_project_v2_single_select_field
    (sel : ('a, Types.project_v2_single_select_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2SingleSelectField" [ "ProjectV2SingleSelectField" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "ProjectV2Field";
      "ProjectV2IterationField";
      "ProjectV2MultiSelectField";
      "ProjectV2SingleSelectField";
    ]
    sel
