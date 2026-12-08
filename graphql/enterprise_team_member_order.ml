(** The input object [EnterpriseTeamMemberOrder].

Ordering options for enterprise team member connections. *)

open Graphql_select

type t = Types.enterprise_team_member_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order enterprise team members by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Enterprise_team_member_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
