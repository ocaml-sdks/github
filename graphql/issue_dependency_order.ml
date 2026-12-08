(** The input object [IssueDependencyOrder].

Ordering options issue dependencies *)

open Graphql_select

type t = Types.issue_dependency_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order issue dependencies by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Issue_dependency_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
