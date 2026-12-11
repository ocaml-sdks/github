(** The object type [ProjectV2ItemFieldSingleSelectValue].

The value of a single select field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_single_select_value

(** The color applied to the selected single-select option. *)
let color : (Types.project_v2_single_select_field_option_color, t) Selection.t =
  Field.scalar "color" "ProjectV2SingleSelectFieldOptionColor"
    Field.(non_null named)
    Project_v2_single_select_field_option_color.jsont

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who created the item. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** A plain-text description of the selected single-select option, such as what the option means. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The description of the selected single-select option, including HTML tags. *)
let description_html : (string option, t) Selection.t =
  Field.scalar "descriptionHTML" "String" Field.named Jsont.string

(** The project field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** The Node ID of the ProjectV2ItemFieldSingleSelectValue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The project item that contains this value. *)
let item (sel : ('a, Types.project_v2_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "item" "ProjectV2Item" Field.(non_null named) sel

(** The name of the selected single select option. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The html name of the selected single select option. *)
let name_html : (string option, t) Selection.t =
  Field.scalar "nameHTML" "String" Field.named Jsont.string

(** The id of the selected single select option. *)
let option_id : (string option, t) Selection.t =
  Field.scalar "optionId" "String" Field.named Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2ItemFieldSingleSelectValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2ItemFieldSingleSelectValue" sel ids
