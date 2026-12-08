(** The enum [EnterpriseServerUserAccountEmailOrderField].

Properties by which Enterprise Server user account email connections can be ordered.

{ul
 {- [`EMAIL]: Order emails by email}} *)

type t = Types.enterprise_server_user_account_email_order_field

let to_string : t -> string = function `EMAIL -> "EMAIL" | `Unknown s -> s
let of_string : string -> t = function "EMAIL" -> `EMAIL | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseServerUserAccountEmailOrderField"
         ~dec:of_string ~enc:to_string Jsont.string))
