(** The union [OrgRestoreMemberAuditEntryMembership].

Types of memberships that can be restored for an Organization member. *)

open Graphql_select

type t = Types.org_restore_member_audit_entry_membership

(** [on_org_restore_member_membership_organization_audit_entry_data sel] is [sel] on the objects of type [OrgRestoreMemberMembershipOrganizationAuditEntryData], and [None] on the others. *)
let on_org_restore_member_membership_organization_audit_entry_data
    (sel :
      ( 'a,
        Types.org_restore_member_membership_organization_audit_entry_data )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgRestoreMemberMembershipOrganizationAuditEntryData"
    [ "OrgRestoreMemberMembershipOrganizationAuditEntryData" ]
    sel

(** [on_org_restore_member_membership_repository_audit_entry_data sel] is [sel] on the objects of type [OrgRestoreMemberMembershipRepositoryAuditEntryData], and [None] on the others. *)
let on_org_restore_member_membership_repository_audit_entry_data
    (sel :
      ( 'a,
        Types.org_restore_member_membership_repository_audit_entry_data )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgRestoreMemberMembershipRepositoryAuditEntryData"
    [ "OrgRestoreMemberMembershipRepositoryAuditEntryData" ]
    sel

(** [on_org_restore_member_membership_team_audit_entry_data sel] is [sel] on the objects of type [OrgRestoreMemberMembershipTeamAuditEntryData], and [None] on the others. *)
let on_org_restore_member_membership_team_audit_entry_data
    (sel :
      ( 'a,
        Types.org_restore_member_membership_team_audit_entry_data )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgRestoreMemberMembershipTeamAuditEntryData"
    [ "OrgRestoreMemberMembershipTeamAuditEntryData" ]
    sel

(** [on_organization_audit_entry_data sel] is [sel] on the objects that implement [OrganizationAuditEntryData], and [None] on the others. *)
let on_organization_audit_entry_data
    (sel : ('a, Types.organization_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationAuditEntryData"
    [ "OrgRestoreMemberMembershipOrganizationAuditEntryData" ]
    sel

(** [on_repository_audit_entry_data sel] is [sel] on the objects that implement [RepositoryAuditEntryData], and [None] on the others. *)
let on_repository_audit_entry_data
    (sel : ('a, Types.repository_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryAuditEntryData"
    [ "OrgRestoreMemberMembershipRepositoryAuditEntryData" ]
    sel

(** [on_team_audit_entry_data sel] is [sel] on the objects that implement [TeamAuditEntryData], and [None] on the others. *)
let on_team_audit_entry_data
    (sel : ('a, Types.team_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAuditEntryData"
    [ "OrgRestoreMemberMembershipTeamAuditEntryData" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(org_restore_member_membership_organization_audit_entry_data :
       ( 'a,
         Types.org_restore_member_membership_organization_audit_entry_data )
       Selection.t
       option)
    ?(org_restore_member_membership_repository_audit_entry_data :
       ( 'a,
         Types.org_restore_member_membership_repository_audit_entry_data )
       Selection.t
       option)
    ?(org_restore_member_membership_team_audit_entry_data :
       ( 'a,
         Types.org_restore_member_membership_team_audit_entry_data )
       Selection.t
       option) ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "OrgRestoreMemberMembershipOrganizationAuditEntryData"
           [ "OrgRestoreMemberMembershipOrganizationAuditEntryData" ])
        org_restore_member_membership_organization_audit_entry_data;
      Option.map
        (Field.case "OrgRestoreMemberMembershipRepositoryAuditEntryData"
           [ "OrgRestoreMemberMembershipRepositoryAuditEntryData" ])
        org_restore_member_membership_repository_audit_entry_data;
      Option.map
        (Field.case "OrgRestoreMemberMembershipTeamAuditEntryData"
           [ "OrgRestoreMemberMembershipTeamAuditEntryData" ])
        org_restore_member_membership_team_audit_entry_data;
    ]
