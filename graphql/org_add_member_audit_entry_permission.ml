(** The enum [OrgAddMemberAuditEntryPermission].

The permissions available to members on an Organization.

{ul
 {- [`READ]: Can read and clone repositories.}
 {- [`ADMIN]: Can read, clone, push, and add collaborators to repositories.}} *)

type t = Types.org_add_member_audit_entry_permission

let to_string : t -> string = function
  | `READ -> "READ"
  | `ADMIN -> "ADMIN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "READ" -> `READ
  | "ADMIN" -> `ADMIN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrgAddMemberAuditEntryPermission" ~dec:of_string
         ~enc:to_string Jsont.string))
