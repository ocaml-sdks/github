(** The enum [EnterpriseServerInstallationOrderField].

Properties by which Enterprise Server installation connections can be ordered.

{ul
 {- [`HOST_NAME]: Order Enterprise Server installations by host name}
 {- [`CUSTOMER_NAME]: Order Enterprise Server installations by customer name}
 {- [`CREATED_AT]: Order Enterprise Server installations by creation time}} *)

type t = Types.enterprise_server_installation_order_field

let to_string : t -> string = function
  | `HOST_NAME -> "HOST_NAME"
  | `CUSTOMER_NAME -> "CUSTOMER_NAME"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "HOST_NAME" -> `HOST_NAME
  | "CUSTOMER_NAME" -> `CUSTOMER_NAME
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseServerInstallationOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
