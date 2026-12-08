(** The enum [IpAllowListUserLevelEnforcementEnabledSettingValue].

The possible values for the IP allow list user-level enforcement enabled setting.

{ul
 {- [`ENABLED]: The setting is enabled for the owner.}
 {- [`DISABLED]: The setting is disabled for the owner.}} *)

type t = Types.ip_allow_list_user_level_enforcement_enabled_setting_value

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
      (Jsont.map ~kind:"IpAllowListUserLevelEnforcementEnabledSettingValue"
         ~dec:of_string ~enc:to_string Jsont.string))
