(** The enum [OrganizationInvitationRole].

The possible organization invitation roles.

{ul
 {- [`DIRECT_MEMBER]: The user is invited to be a direct member of the organization.}
 {- [`ADMIN]: The user is invited to be an admin of the organization.}
 {- [`BILLING_MANAGER]: The user is invited to be a billing manager of the organization.}
 {- [`REINSTATE]: The user's previous role will be reinstated.}} *)

type t = Types.organization_invitation_role

let to_string : t -> string = function
  | `DIRECT_MEMBER -> "DIRECT_MEMBER"
  | `ADMIN -> "ADMIN"
  | `BILLING_MANAGER -> "BILLING_MANAGER"
  | `REINSTATE -> "REINSTATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DIRECT_MEMBER" -> `DIRECT_MEMBER
  | "ADMIN" -> `ADMIN
  | "BILLING_MANAGER" -> `BILLING_MANAGER
  | "REINSTATE" -> `REINSTATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationInvitationRole" ~dec:of_string
         ~enc:to_string Jsont.string))
