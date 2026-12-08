(** The input object [EnterpriseMemberInvitationOrder].

Ordering options for enterprise administrator invitation connections *)

open Graphql_select

type t = Types.enterprise_member_invitation_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order enterprise member invitations by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Enterprise_member_invitation_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
