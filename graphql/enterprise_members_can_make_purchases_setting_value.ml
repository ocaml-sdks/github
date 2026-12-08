(** The enum [EnterpriseMembersCanMakePurchasesSettingValue].

The possible values for the members can make purchases setting.

{ul
 {- [`ENABLED]: The setting is enabled for organizations in the enterprise.}
 {- [`DISABLED]: The setting is disabled for organizations in the enterprise.}} *)

type t = Types.enterprise_members_can_make_purchases_setting_value

let to_string : t -> string = function
  | `ENABLED -> "ENABLED"
  | `DISABLED -> "DISABLED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENABLED" -> `ENABLED
  | "DISABLED" -> `DISABLED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseMembersCanMakePurchasesSettingValue"
         ~dec:of_string ~enc:to_string Jsont.string))
