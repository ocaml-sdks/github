(** The interface [IssueFieldCommon].

Common fields across different issue field types *)

open Graphql_select

type t = Types.issue_field_common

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

(** The issue field's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The issue field's visibility. *)
let visibility : (Types.issue_field_visibility, t) Selection.t =
  Field.scalar "visibility" "IssueFieldVisibility"
    Field.(non_null named)
    Issue_field_visibility.jsont

(** [on_issue_field_date sel] is [sel] on the objects of type [IssueFieldDate], and [None] on the others. *)
let on_issue_field_date (sel : ('a, Types.issue_field_date) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldDate" [ "IssueFieldDate" ] sel

(** [on_issue_field_multi_select sel] is [sel] on the objects of type [IssueFieldMultiSelect], and [None] on the others. *)
let on_issue_field_multi_select
    (sel : ('a, Types.issue_field_multi_select) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldMultiSelect" [ "IssueFieldMultiSelect" ] sel

(** [on_issue_field_number sel] is [sel] on the objects of type [IssueFieldNumber], and [None] on the others. *)
let on_issue_field_number (sel : ('a, Types.issue_field_number) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldNumber" [ "IssueFieldNumber" ] sel

(** [on_issue_field_single_select sel] is [sel] on the objects of type [IssueFieldSingleSelect], and [None] on the others. *)
let on_issue_field_single_select
    (sel : ('a, Types.issue_field_single_select) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldSingleSelect" [ "IssueFieldSingleSelect" ] sel

(** [on_issue_field_text sel] is [sel] on the objects of type [IssueFieldText], and [None] on the others. *)
let on_issue_field_text (sel : ('a, Types.issue_field_text) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldText" [ "IssueFieldText" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "IssueFieldDate";
      "IssueFieldMultiSelect";
      "IssueFieldNumber";
      "IssueFieldSingleSelect";
      "IssueFieldText";
    ]
    sel
