(** The input object [ReactionOrder].

Ways in which lists of reactions can be ordered upon return. *)

open Graphql_select

type t = Types.reaction_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order reactions by.}
 {- [direction]: The direction in which to order reactions by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Reaction_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
