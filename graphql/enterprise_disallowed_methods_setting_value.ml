(** The enum [EnterpriseDisallowedMethodsSettingValue].

The possible values for an enabled/no policy enterprise setting.

{ul
 {- [`INSECURE]: The setting prevents insecure 2FA methods from being used by members of the enterprise.}
 {- [`NO_POLICY]: There is no policy set for preventing insecure 2FA methods from being used by members of the enterprise.}} *)

type t = Types.enterprise_disallowed_methods_setting_value

let to_string : t -> string = function
  | `INSECURE -> "INSECURE"
  | `NO_POLICY -> "NO_POLICY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INSECURE" -> `INSECURE
  | "NO_POLICY" -> `NO_POLICY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseDisallowedMethodsSettingValue" ~dec:of_string
         ~enc:to_string Jsont.string))
