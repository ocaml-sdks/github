(** The object type [IssueFieldMultiSelectValue].

The value of a multi select field in an Issue item. *)

open Graphql_select

type t = Types.issue_field_multi_select_value

(** The issue field that contains this value. *)
let field (sel : ('a, Types.issue_fields) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "field" "IssueFields" Field.named sel

(** The Node ID of the IssueFieldMultiSelectValue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The selected options. *)
let options (sel : ('a, Types.issue_field_single_select_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "options" "IssueFieldSingleSelectOption"
    Field.(non_null (list (non_null named)))
    sel

(** Comma-separated names of the selected options. *)
let value : (string option, t) Selection.t =
  Field.scalar "value" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [IssueFieldMultiSelectValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueFieldMultiSelectValue" sel ids
