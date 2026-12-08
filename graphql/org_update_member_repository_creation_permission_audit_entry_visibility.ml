(** The enum [OrgUpdateMemberRepositoryCreationPermissionAuditEntryVisibility].

The permissions available for repository creation on an Organization.

{ul
 {- [`ALL]: All organization members are restricted from creating any repositories.}
 {- [`PUBLIC]: All organization members are restricted from creating public repositories.}
 {- [`NONE]: All organization members are allowed to create any repositories.}
 {- [`PRIVATE]: All organization members are restricted from creating private repositories.}
 {- [`INTERNAL]: All organization members are restricted from creating internal repositories.}
 {- [`PUBLIC_INTERNAL]: All organization members are restricted from creating public or internal repositories.}
 {- [`PRIVATE_INTERNAL]: All organization members are restricted from creating private or internal repositories.}
 {- [`PUBLIC_PRIVATE]: All organization members are restricted from creating public or private repositories.}} *)

type t =
  Types.org_update_member_repository_creation_permission_audit_entry_visibility

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `PUBLIC -> "PUBLIC"
  | `NONE -> "NONE"
  | `PRIVATE -> "PRIVATE"
  | `INTERNAL -> "INTERNAL"
  | `PUBLIC_INTERNAL -> "PUBLIC_INTERNAL"
  | `PRIVATE_INTERNAL -> "PRIVATE_INTERNAL"
  | `PUBLIC_PRIVATE -> "PUBLIC_PRIVATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "PUBLIC" -> `PUBLIC
  | "NONE" -> `NONE
  | "PRIVATE" -> `PRIVATE
  | "INTERNAL" -> `INTERNAL
  | "PUBLIC_INTERNAL" -> `PUBLIC_INTERNAL
  | "PRIVATE_INTERNAL" -> `PRIVATE_INTERNAL
  | "PUBLIC_PRIVATE" -> `PUBLIC_PRIVATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"OrgUpdateMemberRepositoryCreationPermissionAuditEntryVisibility"
         ~dec:of_string ~enc:to_string Jsont.string))
