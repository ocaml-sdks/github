[@@@ocaml.text
"The interface [TeamAuditEntryData].\n\n\
 Metadata for an audit entry with action team.*"]

open Graphql_select

type t = Types.team_audit_entry_data

(** The team associated with the action *)
let team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.obj "team" "Team" Field.named sel

(** The name of the team *)
let team_name : (string option, t) Selection.t =
  Field.scalar "teamName" "String" Field.named Jsont.string

(** The HTTP path for this team *)
let team_resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "teamResourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for this team *)
let team_url : (Types.uri option, t) Selection.t =
  Field.scalar "teamUrl" "URI" Field.named Uri.jsont

(** [on_org_restore_member_membership_team_audit_entry_data sel] is [sel] on the objects of type [OrgRestoreMemberMembershipTeamAuditEntryData], and [None] on the others. *)
let on_org_restore_member_membership_team_audit_entry_data
    (sel :
      ( 'a,
        Types.org_restore_member_membership_team_audit_entry_data )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgRestoreMemberMembershipTeamAuditEntryData"
    [ "OrgRestoreMemberMembershipTeamAuditEntryData" ]
    sel

(** [on_team_add_member_audit_entry sel] is [sel] on the objects of type [TeamAddMemberAuditEntry], and [None] on the others. *)
let on_team_add_member_audit_entry
    (sel : ('a, Types.team_add_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAddMemberAuditEntry" [ "TeamAddMemberAuditEntry" ] sel

(** [on_team_add_repository_audit_entry sel] is [sel] on the objects of type [TeamAddRepositoryAuditEntry], and [None] on the others. *)
let on_team_add_repository_audit_entry
    (sel : ('a, Types.team_add_repository_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAddRepositoryAuditEntry" [ "TeamAddRepositoryAuditEntry" ] sel

(** [on_team_change_parent_team_audit_entry sel] is [sel] on the objects of type [TeamChangeParentTeamAuditEntry], and [None] on the others. *)
let on_team_change_parent_team_audit_entry
    (sel : ('a, Types.team_change_parent_team_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamChangeParentTeamAuditEntry"
    [ "TeamChangeParentTeamAuditEntry" ]
    sel

(** [on_team_remove_member_audit_entry sel] is [sel] on the objects of type [TeamRemoveMemberAuditEntry], and [None] on the others. *)
let on_team_remove_member_audit_entry
    (sel : ('a, Types.team_remove_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamRemoveMemberAuditEntry" [ "TeamRemoveMemberAuditEntry" ] sel

(** [on_team_remove_repository_audit_entry sel] is [sel] on the objects of type [TeamRemoveRepositoryAuditEntry], and [None] on the others. *)
let on_team_remove_repository_audit_entry
    (sel : ('a, Types.team_remove_repository_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamRemoveRepositoryAuditEntry"
    [ "TeamRemoveRepositoryAuditEntry" ]
    sel

(** [on_audit_entry sel] is [sel] on the objects that implement [AuditEntry], and [None] on the others. *)
let on_audit_entry (sel : ('a, Types.audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AuditEntry"
    [
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_organization_audit_entry_data sel] is [sel] on the objects that implement [OrganizationAuditEntryData], and [None] on the others. *)
let on_organization_audit_entry_data
    (sel : ('a, Types.organization_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationAuditEntryData"
    [
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_repository_audit_entry_data sel] is [sel] on the objects that implement [RepositoryAuditEntryData], and [None] on the others. *)
let on_repository_audit_entry_data
    (sel : ('a, Types.repository_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryAuditEntryData"
    [ "TeamAddRepositoryAuditEntry"; "TeamRemoveRepositoryAuditEntry" ]
    sel
