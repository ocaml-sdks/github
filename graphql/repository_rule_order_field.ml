(** The enum [RepositoryRuleOrderField].

Properties by which repository rule connections can be ordered.

{ul
 {- [`UPDATED_AT]: Order repository rules by updated time}
 {- [`CREATED_AT]: Order repository rules by created time}
 {- [`TYPE]: Order repository rules by type}} *)

type t = Types.repository_rule_order_field

let to_string : t -> string = function
  | `UPDATED_AT -> "UPDATED_AT"
  | `CREATED_AT -> "CREATED_AT"
  | `TYPE -> "TYPE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UPDATED_AT" -> `UPDATED_AT
  | "CREATED_AT" -> `CREATED_AT
  | "TYPE" -> `TYPE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryRuleOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
