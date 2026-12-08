(** The object type [ProjectV2ItemIssueFieldValue].

The value of an issue field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_issue_field_value

(** Field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** Value of the Issue Field *)
let issue_field_value
    (sel : ('a, Types.project_v2_issue_field_values) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueFieldValue" "ProjectV2IssueFieldValues" Field.named sel
