(** The union [ProjectV2IssueFieldValues].

Possible issue field values for a Project item. *)

open Graphql_select

type t = Types.project_v2_issue_field_values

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

(** [on_issue_field_value_common sel] is [sel] on the objects that implement [IssueFieldValueCommon], and [None] on the others. *)
let on_issue_field_value_common
    (sel : ('a, Types.issue_field_value_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldValueCommon"
    [
      "IssueFieldDateValue";
      "IssueFieldMultiSelectValue";
      "IssueFieldNumberValue";
      "IssueFieldSingleSelectValue";
      "IssueFieldTextValue";
    ]
    sel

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

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(issue_field_date_value :
       ('a, Types.issue_field_date_value) Selection.t option)
    ?(issue_field_multi_select_value :
       ('a, Types.issue_field_multi_select_value) Selection.t option)
    ?(issue_field_number_value :
       ('a, Types.issue_field_number_value) Selection.t option)
    ?(issue_field_single_select_value :
       ('a, Types.issue_field_single_select_value) Selection.t option)
    ?(issue_field_text_value :
       ('a, Types.issue_field_text_value) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "IssueFieldDateValue" [ "IssueFieldDateValue" ])
        issue_field_date_value;
      Option.map
        (Field.case "IssueFieldMultiSelectValue"
           [ "IssueFieldMultiSelectValue" ])
        issue_field_multi_select_value;
      Option.map
        (Field.case "IssueFieldNumberValue" [ "IssueFieldNumberValue" ])
        issue_field_number_value;
      Option.map
        (Field.case "IssueFieldSingleSelectValue"
           [ "IssueFieldSingleSelectValue" ])
        issue_field_single_select_value;
      Option.map
        (Field.case "IssueFieldTextValue" [ "IssueFieldTextValue" ])
        issue_field_text_value;
    ]
