(** The object type [ProjectV2ItemFieldReviewerValue].

The value of a reviewers field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_reviewer_value

(** The field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** The reviewers for this field.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let reviewers ?after ?before ?first ?last
    (sel : ('a, Types.requested_reviewer_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "reviewers" "RequestedReviewerConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel
