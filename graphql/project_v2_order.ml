(** The input object [ProjectV2Order].

Ways in which lists of projects can be ordered upon return. *)

open Graphql_select

type t = Types.project_v2_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order projects by.}
 {- [direction]: The direction in which to order projects by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Project_v2_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
