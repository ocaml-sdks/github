(** The input object [EnterpriseServerUserAccountsUploadOrder].

Ordering options for Enterprise Server user accounts upload connections. *)

open Graphql_select

type t = Types.enterprise_server_user_accounts_upload_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order user accounts uploads by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field"
        Enterprise_server_user_accounts_upload_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
