(** The object type [ProjectV2ItemFieldMultiSelectValue].

The value of a multi select field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_multi_select_value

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

(** The Node ID of the ProjectV2ItemFieldMultiSelectValue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The project item that contains this value. *)
let item (sel : ('a, Types.project_v2_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "item" "ProjectV2Item" Field.(non_null named) sel

(** The selected multi select options. *)
let options (sel : ('a, Types.project_v2_multi_select_field_option) Selection.t)
    : ('a list option, t) Selection.t =
  Field.obj "options" "ProjectV2MultiSelectFieldOption"
    Field.(list (non_null named))
    sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Comma-separated names of the selected multi select options. *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2ItemFieldMultiSelectValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2ItemFieldMultiSelectValue" sel ids
