(** The input object [SavedReplyOrder].

Ordering options for saved reply connections. *)

open Graphql_select

type t = Types.saved_reply_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order saved replies by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Saved_reply_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
