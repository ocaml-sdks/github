(** The enum [EnterpriseDefaultRepositoryPermissionSettingValue].

The possible values for the enterprise base repository permission setting.

{ul
 {- [`NO_POLICY]: Organizations in the enterprise choose base repository permissions for their members.}
 {- [`ADMIN]: Organization members will be able to clone, pull, push, and add new collaborators to all organization repositories.}
 {- [`WRITE]: Organization members will be able to clone, pull, and push all organization repositories.}
 {- [`READ]: Organization members will be able to clone and pull all organization repositories.}
 {- [`NONE]: Organization members will only be able to clone and pull public repositories.}} *)

type t = Types.enterprise_default_repository_permission_setting_value

let to_string : t -> string = function
  | `NO_POLICY -> "NO_POLICY"
  | `ADMIN -> "ADMIN"
  | `WRITE -> "WRITE"
  | `READ -> "READ"
  | `NONE -> "NONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NO_POLICY" -> `NO_POLICY
  | "ADMIN" -> `ADMIN
  | "WRITE" -> `WRITE
  | "READ" -> `READ
  | "NONE" -> `NONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseDefaultRepositoryPermissionSettingValue"
         ~dec:of_string ~enc:to_string Jsont.string))
