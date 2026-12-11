(** The union [IssueFields].

Possible issue fields. *)

open Graphql_select

type t = Types.issue_fields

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

(** [on_issue_field_common sel] is [sel] on the objects that implement [IssueFieldCommon], and [None] on the others. *)
let on_issue_field_common (sel : ('a, Types.issue_field_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldCommon"
    [
      "IssueFieldDate";
      "IssueFieldMultiSelect";
      "IssueFieldNumber";
      "IssueFieldSingleSelect";
      "IssueFieldText";
    ]
    sel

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

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(issue_field_date : ('a, Types.issue_field_date) Selection.t option)
    ?(issue_field_multi_select :
       ('a, Types.issue_field_multi_select) Selection.t option)
    ?(issue_field_number : ('a, Types.issue_field_number) Selection.t option)
    ?(issue_field_single_select :
       ('a, Types.issue_field_single_select) Selection.t option)
    ?(issue_field_text : ('a, Types.issue_field_text) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "IssueFieldDate" [ "IssueFieldDate" ])
        issue_field_date;
      Option.map
        (Field.case "IssueFieldMultiSelect" [ "IssueFieldMultiSelect" ])
        issue_field_multi_select;
      Option.map
        (Field.case "IssueFieldNumber" [ "IssueFieldNumber" ])
        issue_field_number;
      Option.map
        (Field.case "IssueFieldSingleSelect" [ "IssueFieldSingleSelect" ])
        issue_field_single_select;
      Option.map
        (Field.case "IssueFieldText" [ "IssueFieldText" ])
        issue_field_text;
    ]
