(** The input object [IssueCommentOrder].

Ways in which lists of issue comments can be ordered upon return. *)

open Graphql_select

type t = Types.issue_comment_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order issue comments by.}
 {- [direction]: The direction in which to order issue comments by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Issue_comment_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
