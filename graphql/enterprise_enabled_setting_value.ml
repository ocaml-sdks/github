(** The enum [EnterpriseEnabledSettingValue].

The possible values for an enabled/no policy enterprise setting.

{ul
 {- [`ENABLED]: The setting is enabled for organizations in the enterprise.}
 {- [`NO_POLICY]: There is no policy set for organizations in the enterprise.}} *)

type t = Types.enterprise_enabled_setting_value

let to_string : t -> string = function
  | `ENABLED -> "ENABLED"
  | `NO_POLICY -> "NO_POLICY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENABLED" -> `ENABLED
  | "NO_POLICY" -> `NO_POLICY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseEnabledSettingValue" ~dec:of_string
         ~enc:to_string Jsont.string))
