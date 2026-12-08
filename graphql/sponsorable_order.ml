(** The input object [SponsorableOrder].

Ordering options for connections to get sponsorable entities for GitHub Sponsors. *)

open Graphql_select

type t = Types.sponsorable_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order sponsorable entities by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Sponsorable_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
