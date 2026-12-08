(** The input object [MannequinOrder].

Ordering options for mannequins. *)

open Graphql_select

type t = Types.mannequin_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order mannequins by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Mannequin_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
