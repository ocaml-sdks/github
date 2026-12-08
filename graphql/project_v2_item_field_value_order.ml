(** The input object [ProjectV2ItemFieldValueOrder].

Ordering options for project v2 item field value connections *)

open Graphql_select

type t = Types.project_v2_item_field_value_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order the project v2 item field values by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Project_v2_item_field_value_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
