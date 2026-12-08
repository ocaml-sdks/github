(** The input object [SponsorshipNewsletterOrder].

Ordering options for sponsorship newsletter connections. *)

open Graphql_select

type t = Types.sponsorship_newsletter_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order sponsorship newsletters by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Sponsorship_newsletter_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
