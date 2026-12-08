(** The input object [IpAllowListEntryOrder].

Ordering options for IP allow list entry connections. *)

open Graphql_select

type t = Types.ip_allow_list_entry_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order IP allow list entries by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Ip_allow_list_entry_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
