(** The input object [LabelOrder].

Ways in which lists of labels can be ordered upon return. *)

open Graphql_select

type t = Types.label_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order labels by.}
 {- [direction]: The direction in which to order labels by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Label_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
