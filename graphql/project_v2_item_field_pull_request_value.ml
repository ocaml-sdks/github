(** The object type [ProjectV2ItemFieldPullRequestValue].

The value of a pull request field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_pull_request_value

(** The field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** The pull requests for this field

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for pull requests.}} *)
let pull_requests ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.pull_request_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequests" "PullRequestConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "PullRequestOrder" Input.jsont
          (order_by : Types.pull_request_order option);
      ]
    sel
