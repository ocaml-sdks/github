(** The enum [OrgUpdateDefaultRepositoryPermissionAuditEntryPermission].

The default permission a repository can have in an Organization.

{ul
 {- [`READ]: Can read and clone repositories.}
 {- [`WRITE]: Can read, clone and push to repositories.}
 {- [`ADMIN]: Can read, clone, push, and add collaborators to repositories.}
 {- [`NONE]: No default permission value.}} *)

type t = Types.org_update_default_repository_permission_audit_entry_permission

let to_string : t -> string = function
  | `READ -> "READ"
  | `WRITE -> "WRITE"
  | `ADMIN -> "ADMIN"
  | `NONE -> "NONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "READ" -> `READ
  | "WRITE" -> `WRITE
  | "ADMIN" -> `ADMIN
  | "NONE" -> `NONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"OrgUpdateDefaultRepositoryPermissionAuditEntryPermission"
         ~dec:of_string ~enc:to_string Jsont.string))
