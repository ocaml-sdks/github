(** The enum [OrganizationMemberRole].

The possible roles within an organization for its members.

{ul
 {- [`MEMBER]: The user is a member of the organization.}
 {- [`ADMIN]: The user is an administrator of the organization.}} *)

type t = Types.organization_member_role

let to_string : t -> string = function
  | `MEMBER -> "MEMBER"
  | `ADMIN -> "ADMIN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MEMBER" -> `MEMBER
  | "ADMIN" -> `ADMIN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationMemberRole" ~dec:of_string ~enc:to_string
         Jsont.string))
