(** The enum [IpAllowListEntryOrderField].

Properties by which IP allow list entry connections can be ordered.

{ul
 {- [`CREATED_AT]: Order IP allow list entries by creation time.}
 {- [`ALLOW_LIST_VALUE]: Order IP allow list entries by the allow list value.}} *)

type t = Types.ip_allow_list_entry_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `ALLOW_LIST_VALUE -> "ALLOW_LIST_VALUE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "ALLOW_LIST_VALUE" -> `ALLOW_LIST_VALUE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IpAllowListEntryOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
