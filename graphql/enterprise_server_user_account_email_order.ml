(** The input object [EnterpriseServerUserAccountEmailOrder].

Ordering options for Enterprise Server user account email connections. *)

open Graphql_select

type t = Types.enterprise_server_user_account_email_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order emails by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Enterprise_server_user_account_email_order_field.jsont
        field;
      Input.field "direction" Order_direction.jsont direction;
    ]
