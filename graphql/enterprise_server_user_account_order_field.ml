(** The enum [EnterpriseServerUserAccountOrderField].

Properties by which Enterprise Server user account connections can be ordered.

{ul
 {- [`LOGIN]: Order user accounts by login}
 {- [`REMOTE_CREATED_AT]: Order user accounts by creation time on the Enterprise Server installation}} *)

type t = Types.enterprise_server_user_account_order_field

let to_string : t -> string = function
  | `LOGIN -> "LOGIN"
  | `REMOTE_CREATED_AT -> "REMOTE_CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LOGIN" -> `LOGIN
  | "REMOTE_CREATED_AT" -> `REMOTE_CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseServerUserAccountOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
