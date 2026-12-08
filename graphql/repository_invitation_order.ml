(** The input object [RepositoryInvitationOrder].

Ordering options for repository invitation connections. *)

open Graphql_select

type t = Types.repository_invitation_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order repository invitations by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Repository_invitation_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
