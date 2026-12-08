(** The enum [OrgEnterpriseOwnerOrderField].

Properties by which enterprise owners can be ordered.

{ul
 {- [`LOGIN]: Order enterprise owners by login.}} *)

type t = Types.org_enterprise_owner_order_field

let to_string : t -> string = function `LOGIN -> "LOGIN" | `Unknown s -> s
let of_string : string -> t = function "LOGIN" -> `LOGIN | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrgEnterpriseOwnerOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
