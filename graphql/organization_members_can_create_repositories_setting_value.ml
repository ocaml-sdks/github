(** The enum [OrganizationMembersCanCreateRepositoriesSettingValue].

The possible values for the members can create repositories setting on an organization.

{ul
 {- [`ALL]: Members will be able to create public and private repositories.}
 {- [`PRIVATE]: Members will be able to create only private repositories.}
 {- [`INTERNAL]: Members will be able to create only internal repositories.}
 {- [`DISABLED]: Members will not be able to create public or private repositories.}} *)

type t = Types.organization_members_can_create_repositories_setting_value

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `PRIVATE -> "PRIVATE"
  | `INTERNAL -> "INTERNAL"
  | `DISABLED -> "DISABLED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "PRIVATE" -> `PRIVATE
  | "INTERNAL" -> `INTERNAL
  | "DISABLED" -> `DISABLED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationMembersCanCreateRepositoriesSettingValue"
         ~dec:of_string ~enc:to_string Jsont.string))
