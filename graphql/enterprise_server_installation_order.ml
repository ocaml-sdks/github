(** The input object [EnterpriseServerInstallationOrder].

Ordering options for Enterprise Server installation connections. *)

open Graphql_select

type t = Types.enterprise_server_installation_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order Enterprise Server installations by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Enterprise_server_installation_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
