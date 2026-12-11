(** The interface [IssueFieldValueCommon].

Common fields across different issue field value types *)

open Graphql_select

type t = Types.issue_field_value_common

(** The issue field that contains this value. *)
let field (sel : ('a, Types.issue_fields) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "field" "IssueFields" Field.named sel

(** [on_issue_field_date_value sel] is [sel] on the objects of type [IssueFieldDateValue], and [None] on the others. *)
let on_issue_field_date_value
    (sel : ('a, Types.issue_field_date_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldDateValue" [ "IssueFieldDateValue" ] sel

(** [on_issue_field_multi_select_value sel] is [sel] on the objects of type [IssueFieldMultiSelectValue], and [None] on the others. *)
let on_issue_field_multi_select_value
    (sel : ('a, Types.issue_field_multi_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldMultiSelectValue" [ "IssueFieldMultiSelectValue" ] sel

(** [on_issue_field_number_value sel] is [sel] on the objects of type [IssueFieldNumberValue], and [None] on the others. *)
let on_issue_field_number_value
    (sel : ('a, Types.issue_field_number_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldNumberValue" [ "IssueFieldNumberValue" ] sel

(** [on_issue_field_single_select_value sel] is [sel] on the objects of type [IssueFieldSingleSelectValue], and [None] on the others. *)
let on_issue_field_single_select_value
    (sel : ('a, Types.issue_field_single_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldSingleSelectValue" [ "IssueFieldSingleSelectValue" ] sel

(** [on_issue_field_text_value sel] is [sel] on the objects of type [IssueFieldTextValue], and [None] on the others. *)
let on_issue_field_text_value
    (sel : ('a, Types.issue_field_text_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldTextValue" [ "IssueFieldTextValue" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "IssueFieldDateValue";
      "IssueFieldMultiSelectValue";
      "IssueFieldNumberValue";
      "IssueFieldSingleSelectValue";
      "IssueFieldTextValue";
    ]
    sel
