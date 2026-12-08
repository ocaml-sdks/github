(** The input object [ProjectV2StatusOrder].

Ways in which project v2 status updates can be ordered. *)

open Graphql_select

type t = Types.project_v2_status_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field by which to order nodes.}
 {- [direction]: The direction in which to order nodes.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Project_v2_status_update_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
