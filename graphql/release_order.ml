(** The input object [ReleaseOrder].

Ways in which lists of releases can be ordered upon return. *)

open Graphql_select

type t = Types.release_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order releases by.}
 {- [direction]: The direction in which to order releases by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Release_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
