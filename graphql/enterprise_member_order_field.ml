(** The enum [EnterpriseMemberOrderField].

Properties by which enterprise member connections can be ordered.

{ul
 {- [`LOGIN]: Order enterprise members by login}
 {- [`CREATED_AT]: Order enterprise members by creation time}} *)

type t = Types.enterprise_member_order_field

let to_string : t -> string = function
  | `LOGIN -> "LOGIN"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LOGIN" -> `LOGIN
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseMemberOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
