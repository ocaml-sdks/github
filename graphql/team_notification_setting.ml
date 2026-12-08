(** The enum [TeamNotificationSetting].

The possible team notification values.

{ul
 {- [`NOTIFICATIONS_ENABLED]: Everyone will receive notifications when the team is \@mentioned.}
 {- [`NOTIFICATIONS_DISABLED]: No one will receive notifications.}} *)

type t = Types.team_notification_setting

let to_string : t -> string = function
  | `NOTIFICATIONS_ENABLED -> "NOTIFICATIONS_ENABLED"
  | `NOTIFICATIONS_DISABLED -> "NOTIFICATIONS_DISABLED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NOTIFICATIONS_ENABLED" -> `NOTIFICATIONS_ENABLED
  | "NOTIFICATIONS_DISABLED" -> `NOTIFICATIONS_DISABLED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamNotificationSetting" ~dec:of_string ~enc:to_string
         Jsont.string))
