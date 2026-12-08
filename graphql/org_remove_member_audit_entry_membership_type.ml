(** The enum [OrgRemoveMemberAuditEntryMembershipType].

The type of membership a user has with an Organization.

{ul
 {- [`SUSPENDED]: A suspended member.}
 {- [`DIRECT_MEMBER]: A direct member is a user that is a member of the Organization.}
 {- [`ADMIN]: Organization owners have full access and can change several settings, including the names of repositories that belong to the Organization and Owners team membership. In addition, organization owners can delete the organization and all of its repositories.}
 {- [`BILLING_MANAGER]: A billing manager is a user who manages the billing settings for the Organization, such as updating payment information.}
 {- [`UNAFFILIATED]: An unaffiliated collaborator is a person who is not a member of the Organization and does not have access to any repositories in the Organization.}
 {- [`OUTSIDE_COLLABORATOR]: An outside collaborator is a person who isn't explicitly a member of the Organization, but who has Read, Write, or Admin permissions to one or more repositories in the organization.}} *)

type t = Types.org_remove_member_audit_entry_membership_type

let to_string : t -> string = function
  | `SUSPENDED -> "SUSPENDED"
  | `DIRECT_MEMBER -> "DIRECT_MEMBER"
  | `ADMIN -> "ADMIN"
  | `BILLING_MANAGER -> "BILLING_MANAGER"
  | `UNAFFILIATED -> "UNAFFILIATED"
  | `OUTSIDE_COLLABORATOR -> "OUTSIDE_COLLABORATOR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SUSPENDED" -> `SUSPENDED
  | "DIRECT_MEMBER" -> `DIRECT_MEMBER
  | "ADMIN" -> `ADMIN
  | "BILLING_MANAGER" -> `BILLING_MANAGER
  | "UNAFFILIATED" -> `UNAFFILIATED
  | "OUTSIDE_COLLABORATOR" -> `OUTSIDE_COLLABORATOR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrgRemoveMemberAuditEntryMembershipType" ~dec:of_string
         ~enc:to_string Jsont.string))
