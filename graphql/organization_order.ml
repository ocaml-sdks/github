(** The input object [OrganizationOrder].

Ordering options for organization connections. *)

open Graphql_select

type t = Types.organization_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order organizations by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Organization_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
