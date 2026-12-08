(** The input object [SponsorshipOrder].

Ordering options for sponsorship connections. *)

open Graphql_select

type t = Types.sponsorship_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order sponsorship by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Sponsorship_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
