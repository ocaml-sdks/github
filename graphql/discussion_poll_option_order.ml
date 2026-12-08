(** The input object [DiscussionPollOptionOrder].

Ordering options for discussion poll option connections. *)

open Graphql_select

type t = Types.discussion_poll_option_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order poll options by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Discussion_poll_option_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
