(** The input object [ProjectV2FieldOrder].

Ordering options for project v2 field connections *)

open Graphql_select

type t = Types.project_v2_field_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order the project v2 fields by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Project_v2_field_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
