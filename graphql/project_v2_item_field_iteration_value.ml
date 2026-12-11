(** The object type [ProjectV2ItemFieldIterationValue].

The value of an iteration field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_iteration_value

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who created the item. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The duration of the iteration in days. *)
let duration : (int, t) Selection.t =
  Field.scalar "duration" "Int" Field.(non_null named) Scalar.small_int

(** The project field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** The Node ID of the ProjectV2ItemFieldIterationValue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The project item that contains this value. *)
let item (sel : ('a, Types.project_v2_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "item" "ProjectV2Item" Field.(non_null named) sel

(** The ID of the iteration. *)
let iteration_id : (string, t) Selection.t =
  Field.scalar "iterationId" "String" Field.(non_null named) Jsont.string

(** The start date of the iteration. *)
let start_date : (Ptime.date, t) Selection.t =
  Field.scalar "startDate" "Date" Field.(non_null named) Scalar.date

(** The title of the iteration. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The title of the iteration, with HTML. *)
let title_html : (string, t) Selection.t =
  Field.scalar "titleHTML" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2ItemFieldIterationValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2ItemFieldIterationValue" sel ids
