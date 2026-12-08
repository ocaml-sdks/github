(** The input object [IssueRelatesToOrder].

Ordering options for related issues *)

open Graphql_select

type t = Types.issue_relates_to_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order related issues by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Issue_relates_to_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
