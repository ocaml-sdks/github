(** The enum [OrganizationCopilotCodeReviewSettingsConflict].

Why an organization's Copilot code review settings were not updated.

{ul
 {- [`SETTING_NOT_EDITABLE]: The organization cannot change a submitted setting.}} *)

type t = Types.organization_copilot_code_review_settings_conflict

let to_string : t -> string = function
  | `SETTING_NOT_EDITABLE -> "SETTING_NOT_EDITABLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SETTING_NOT_EDITABLE" -> `SETTING_NOT_EDITABLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationCopilotCodeReviewSettingsConflict"
         ~dec:of_string ~enc:to_string Jsont.string))
