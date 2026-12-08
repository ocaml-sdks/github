(** The input object [EnterpriseTeamOrganizationOrder].

Ordering options for enterprise team organization connections. *)

open Graphql_select

type t = Types.enterprise_team_organization_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order organizations by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Enterprise_team_organization_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
