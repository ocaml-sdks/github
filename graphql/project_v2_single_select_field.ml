(** The object type [ProjectV2SingleSelectField].

A single select field inside a project. *)

open Graphql_select

type t = Types.project_v2_single_select_field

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

(** The Node ID of the ProjectV2SingleSelectField object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Returns true if this field is associated with an issue field *)
let is_issue_field : (bool, t) Selection.t =
  Field.scalar "isIssueField" "Boolean" Field.(non_null named) Jsont.bool

(** The issue field associated with this project field, if any *)
let issue_field (sel : ('a, Types.issue_fields) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueField" "IssueFields" Field.named sel

(** The project field's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Options for the single select field

{ul
 {- [names]: Filter returned options to only those matching these names, case insensitive.}} *)
let options ?names
    (sel : ('a, Types.project_v2_single_select_field_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "options" "ProjectV2SingleSelectFieldOption"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "names" "[String!]" (Jsont.list Jsont.string) names ]
    sel

(** The project that contains this field. *)
let project (sel : ('a, Types.project_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2SingleSelectField] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2SingleSelectField" sel ids
