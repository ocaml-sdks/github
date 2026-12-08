(** The enum [EnterpriseMembersCanCreateRepositoriesSettingValue].

The possible values for the enterprise members can create repositories setting.

{ul
 {- [`NO_POLICY]: Organization owners choose whether to allow members to create repositories.}
 {- [`ALL]: Members will be able to create public and private repositories.}
 {- [`PUBLIC]: Members will be able to create only public repositories.}
 {- [`PRIVATE]: Members will be able to create only private repositories.}
 {- [`DISABLED]: Members will not be able to create public or private repositories.}} *)

type t = Types.enterprise_members_can_create_repositories_setting_value

let to_string : t -> string = function
  | `NO_POLICY -> "NO_POLICY"
  | `ALL -> "ALL"
  | `PUBLIC -> "PUBLIC"
  | `PRIVATE -> "PRIVATE"
  | `DISABLED -> "DISABLED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NO_POLICY" -> `NO_POLICY
  | "ALL" -> `ALL
  | "PUBLIC" -> `PUBLIC
  | "PRIVATE" -> `PRIVATE
  | "DISABLED" -> `DISABLED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseMembersCanCreateRepositoriesSettingValue"
         ~dec:of_string ~enc:to_string Jsont.string))
