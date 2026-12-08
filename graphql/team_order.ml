(** The input object [TeamOrder].

Ways in which team connections can be ordered. *)

open Graphql_select

type t = Types.team_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order nodes by.}
 {- [direction]: The direction in which to order nodes.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Team_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
