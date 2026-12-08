(** The input object [EnterpriseOrder].

Ordering options for enterprises. *)

open Graphql_select

type t = Types.enterprise_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order enterprises by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Enterprise_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
