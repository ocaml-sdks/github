(** The input object [OrgEnterpriseOwnerOrder].

Ordering options for an organization's enterprise owner connections. *)

open Graphql_select

type t = Types.org_enterprise_owner_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order enterprise owners by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Org_enterprise_owner_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
