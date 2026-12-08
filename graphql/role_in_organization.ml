(** The enum [RoleInOrganization].

Possible roles a user may have in relation to an organization.

{ul
 {- [`OWNER]: A user with full administrative access to the organization.}
 {- [`DIRECT_MEMBER]: A user who is a direct member of the organization.}
 {- [`UNAFFILIATED]: A user who is unaffiliated with the organization.}} *)

type t = Types.role_in_organization

let to_string : t -> string = function
  | `OWNER -> "OWNER"
  | `DIRECT_MEMBER -> "DIRECT_MEMBER"
  | `UNAFFILIATED -> "UNAFFILIATED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OWNER" -> `OWNER
  | "DIRECT_MEMBER" -> `DIRECT_MEMBER
  | "UNAFFILIATED" -> `UNAFFILIATED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RoleInOrganization" ~dec:of_string ~enc:to_string
         Jsont.string))
