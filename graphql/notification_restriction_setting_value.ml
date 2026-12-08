(** The enum [NotificationRestrictionSettingValue].

The possible values for the notification restriction setting.

{ul
 {- [`ENABLED]: The setting is enabled for the owner.}
 {- [`DISABLED]: The setting is disabled for the owner.}} *)

type t = Types.notification_restriction_setting_value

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
      (Jsont.map ~kind:"NotificationRestrictionSettingValue" ~dec:of_string
         ~enc:to_string Jsont.string))
