(** The input object [PinnedEnvironmentOrder].

Ordering options for pinned environments *)

open Graphql_select

type t = Types.pinned_environment_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order pinned environments by.}
 {- [direction]: The direction in which to order pinned environments by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Pinned_environment_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
