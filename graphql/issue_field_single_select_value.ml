(** The object type [IssueFieldSingleSelectValue].

The value of a single select field in an Issue item. *)

open Graphql_select

type t = Types.issue_field_single_select_value

(** The option's display color. *)
let color : (Types.issue_field_single_select_option_color, t) Selection.t =
  Field.scalar "color" "IssueFieldSingleSelectOptionColor"
    Field.(non_null named)
    Issue_field_single_select_option_color.jsont

(** The option's plain-text description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The issue field that contains this value. *)
let field (sel : ('a, Types.issue_fields) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "field" "IssueFields" Field.named sel

(** The Node ID of the IssueFieldSingleSelectValue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The option's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The selected option's global relay ID. *)
let option_id : (string option, t) Selection.t =
  Field.scalar "optionId" "String" Field.named Jsont.string

(** The option's name text (alias for [name], for consistency with other field value types). *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [IssueFieldSingleSelectValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueFieldSingleSelectValue" sel ids
