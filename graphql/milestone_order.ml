(** The input object [MilestoneOrder].

Ordering options for milestone connections. *)

open Graphql_select

type t = Types.milestone_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order milestones by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Milestone_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
