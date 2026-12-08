(** The input object [IssueTypeOrder].

Ordering options for issue types connections *)

open Graphql_select

type t = Types.issue_type_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order issue types by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Issue_type_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
