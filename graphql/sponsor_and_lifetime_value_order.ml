(** The input object [SponsorAndLifetimeValueOrder].

Ordering options for connections to get sponsor entities and associated USD amounts for GitHub Sponsors. *)

open Graphql_select

type t = Types.sponsor_and_lifetime_value_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order results by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Sponsor_and_lifetime_value_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
