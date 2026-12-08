(** The enum [EnterpriseServerUserAccountsUploadOrderField].

Properties by which Enterprise Server user accounts upload connections can be ordered.

{ul
 {- [`CREATED_AT]: Order user accounts uploads by creation time}} *)

type t = Types.enterprise_server_user_accounts_upload_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseServerUserAccountsUploadOrderField"
         ~dec:of_string ~enc:to_string Jsont.string))
