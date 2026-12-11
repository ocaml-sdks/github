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

(** [lookup sel ids] is [sel] on the objects of type [IssueFieldNumberValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueFieldNumberValue" sel ids
