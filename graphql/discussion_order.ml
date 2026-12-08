(** The input object [DiscussionOrder].

Ways in which lists of discussions can be ordered upon return. *)

open Graphql_select

type t = Types.discussion_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field by which to order discussions.}
 {- [direction]: The direction in which to order discussions by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Discussion_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
