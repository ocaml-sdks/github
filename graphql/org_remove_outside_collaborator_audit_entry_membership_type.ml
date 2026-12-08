(** The enum [OrgRemoveOutsideCollaboratorAuditEntryMembershipType].

The type of membership a user has with an Organization.

{ul
 {- [`OUTSIDE_COLLABORATOR]: An outside collaborator is a person who isn't explicitly a member of the Organization, but who has Read, Write, or Admin permissions to one or more repositories in the organization.}
 {- [`UNAFFILIATED]: An unaffiliated collaborator is a person who is not a member of the Organization and does not have access to any repositories in the organization.}
 {- [`BILLING_MANAGER]: A billing manager is a user who manages the billing settings for the Organization, such as updating payment information.}} *)

type t = Types.org_remove_outside_collaborator_audit_entry_membership_type

let to_string : t -> string = function
  | `OUTSIDE_COLLABORATOR -> "OUTSIDE_COLLABORATOR"
  | `UNAFFILIATED -> "UNAFFILIATED"
  | `BILLING_MANAGER -> "BILLING_MANAGER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OUTSIDE_COLLABORATOR" -> `OUTSIDE_COLLABORATOR
  | "UNAFFILIATED" -> `UNAFFILIATED
  | "BILLING_MANAGER" -> `BILLING_MANAGER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrgRemoveOutsideCollaboratorAuditEntryMembershipType"
         ~dec:of_string ~enc:to_string Jsont.string))
