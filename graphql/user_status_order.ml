(** The input object [UserStatusOrder].

Ordering options for user status connections. *)

open Graphql_select

type t = Types.user_status_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order user statuses by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" User_status_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
