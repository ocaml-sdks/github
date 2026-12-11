(** The object type [IssueFieldSingleSelect].

Represents a single select issue field. *)

open Graphql_select

type t = Types.issue_field_single_select

(** The issue field's creation timestamp. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The issue field's data type. *)
let data_type : (Types.issue_field_data_type, t) Selection.t =
  Field.scalar "dataType" "IssueFieldDataType"
    Field.(non_null named)
    Issue_field_data_type.jsont

(** The issue field's description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the IssueFieldSingleSelect object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The issue field's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Options for the single select field *)
let options (sel : ('a, Types.issue_field_single_select_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "options" "IssueFieldSingleSelectOption"
    Field.(non_null (list (non_null named)))
    sel

(** The issue field's visibility. *)
let visibility : (Types.issue_field_visibility, t) Selection.t =
  Field.scalar "visibility" "IssueFieldVisibility"
    Field.(non_null named)
    Issue_field_visibility.jsont

(** [lookup sel ids] is [sel] on the objects of type [IssueFieldSingleSelect] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueFieldSingleSelect" sel ids
