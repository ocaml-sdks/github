(** The input object [SponsorOrder].

Ordering options for connections to get sponsor entities for GitHub Sponsors. *)

open Graphql_select

type t = Types.sponsor_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order sponsor entities by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Sponsor_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
