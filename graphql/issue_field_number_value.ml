(** The object type [IssueFieldNumberValue].

The value of a number field in an Issue item. *)

open Graphql_select

type t = Types.issue_field_number_value

(** The issue field that contains this value. *)
let field (sel : ('a, Types.issue_fields) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "field" "IssueFields" Field.named sel

(** The Node ID of the IssueFieldNumberValue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Value of the field. *)
let value : (float, t) Selection.t =
  Field.scalar "value" "Float" Field.(non_null named) Jsont.number
