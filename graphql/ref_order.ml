(** The input object [RefOrder].

Ways in which lists of git refs can be ordered upon return. *)

open Graphql_select

type t = Types.ref_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order refs by.}
 {- [direction]: The direction in which to order refs by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Ref_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
