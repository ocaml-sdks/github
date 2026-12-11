(** The object type [IssueFieldSingleSelectOption].

Represents an option in a single-select issue field. *)

open Graphql_select

type t = Types.issue_field_single_select_option

(** The option's display color. *)
let color : (Types.issue_field_single_select_option_color, t) Selection.t =
  Field.scalar "color" "IssueFieldSingleSelectOptionColor"
    Field.(non_null named)
    Issue_field_single_select_option_color.jsont

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The option's plain-text description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the IssueFieldSingleSelectOption object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The option's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The option's priority order. *)
let priority : (int option, t) Selection.t =
  Field.scalar "priority" "Int" Field.named Scalar.small_int

(** [lookup sel ids] is [sel] on the objects of type [IssueFieldSingleSelectOption] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueFieldSingleSelectOption" sel ids
