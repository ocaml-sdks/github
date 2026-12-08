(** The enum [EnterpriseEnabledDisabledSettingValue].

The possible values for an enabled/disabled enterprise setting.

{ul
 {- [`ENABLED]: The setting is enabled for organizations in the enterprise.}
 {- [`DISABLED]: The setting is disabled for organizations in the enterprise.}
 {- [`NO_POLICY]: There is no policy set for organizations in the enterprise.}} *)

type t = Types.enterprise_enabled_disabled_setting_value

let to_string : t -> string = function
  | `ENABLED -> "ENABLED"
  | `DISABLED -> "DISABLED"
  | `NO_POLICY -> "NO_POLICY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENABLED" -> `ENABLED
  | "DISABLED" -> `DISABLED
  | "NO_POLICY" -> `NO_POLICY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseEnabledDisabledSettingValue" ~dec:of_string
         ~enc:to_string Jsont.string))
