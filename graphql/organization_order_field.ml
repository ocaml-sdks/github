(** The enum [OrganizationOrderField].

Properties by which organization connections can be ordered.

{ul
 {- [`CREATED_AT]: Order organizations by creation time}
 {- [`LOGIN]: Order organizations by login}} *)

type t = Types.organization_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `LOGIN -> "LOGIN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "LOGIN" -> `LOGIN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
