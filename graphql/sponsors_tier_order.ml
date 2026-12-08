(** The input object [SponsorsTierOrder].

Ordering options for Sponsors tiers connections. *)

open Graphql_select

type t = Types.sponsors_tier_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order tiers by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Sponsors_tier_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
