(** The object type [ProjectV2ItemFieldNumberValue].

The value of a number field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_number_value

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

(** The Node ID of the ProjectV2ItemFieldNumberValue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The project item that contains this value. *)
let item (sel : ('a, Types.project_v2_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "item" "ProjectV2Item" Field.(non_null named) sel

(** Number as a float(8) *)
let number : (float option, t) Selection.t =
  Field.scalar "number" "Float" Field.named Jsont.number

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time
