(** The input object [Environments].

Ordering options for environments *)

open Graphql_select

type t = Types.environments

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order environments by.}
 {- [direction]: The direction in which to order environments by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Environment_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
