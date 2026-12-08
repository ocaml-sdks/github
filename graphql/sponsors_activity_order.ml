(** The input object [SponsorsActivityOrder].

Ordering options for GitHub Sponsors activity connections. *)

open Graphql_select

type t = Types.sponsors_activity_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order activity by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Sponsors_activity_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
