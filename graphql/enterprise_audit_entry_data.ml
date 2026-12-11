(** The interface [EnterpriseAuditEntryData].

Metadata for an audit entry containing enterprise account information. *)

open Graphql_select

type t = Types.enterprise_audit_entry_data

(** The HTTP path for this enterprise. *)
let enterprise_resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "enterpriseResourcePath" "URI" Field.named Uri.jsont

(** The slug of the enterprise. *)
let enterprise_slug : (string option, t) Selection.t =
  Field.scalar "enterpriseSlug" "String" Field.named Jsont.string

(** The HTTP URL for this enterprise. *)
let enterprise_url : (Types.uri option, t) Selection.t =
  Field.scalar "enterpriseUrl" "URI" Field.named Uri.jsont

(** [on_members_can_delete_repos_clear_audit_entry sel] is [sel] on the objects of type [MembersCanDeleteReposClearAuditEntry], and [None] on the others. *)
let on_members_can_delete_repos_clear_audit_entry
    (sel : ('a, Types.members_can_delete_repos_clear_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MembersCanDeleteReposClearAuditEntry"
    [ "MembersCanDeleteReposClearAuditEntry" ]
    sel

(** [on_members_can_delete_repos_disable_audit_entry sel] is [sel] on the objects of type [MembersCanDeleteReposDisableAuditEntry], and [None] on the others. *)
let on_members_can_delete_repos_disable_audit_entry
    (sel : ('a, Types.members_can_delete_repos_disable_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "MembersCanDeleteReposDisableAuditEntry"
    [ "MembersCanDeleteReposDisableAuditEntry" ]
    sel

(** [on_members_can_delete_repos_enable_audit_entry sel] is [sel] on the objects of type [MembersCanDeleteReposEnableAuditEntry], and [None] on the others. *)
let on_members_can_delete_repos_enable_audit_entry
    (sel : ('a, Types.members_can_delete_repos_enable_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "MembersCanDeleteReposEnableAuditEntry"
    [ "MembersCanDeleteReposEnableAuditEntry" ]
    sel

(** [on_org_invite_to_business_audit_entry sel] is [sel] on the objects of type [OrgInviteToBusinessAuditEntry], and [None] on the others. *)
let on_org_invite_to_business_audit_entry
    (sel : ('a, Types.org_invite_to_business_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgInviteToBusinessAuditEntry"
    [ "OrgInviteToBusinessAuditEntry" ]
    sel

(** [on_private_repository_forking_disable_audit_entry sel] is [sel] on the objects of type [PrivateRepositoryForkingDisableAuditEntry], and [None] on the others. *)
let on_private_repository_forking_disable_audit_entry
    (sel :
      ('a, Types.private_repository_forking_disable_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PrivateRepositoryForkingDisableAuditEntry"
    [ "PrivateRepositoryForkingDisableAuditEntry" ]
    sel

(** [on_private_repository_forking_enable_audit_entry sel] is [sel] on the objects of type [PrivateRepositoryForkingEnableAuditEntry], and [None] on the others. *)
let on_private_repository_forking_enable_audit_entry
    (sel :
      ('a, Types.private_repository_forking_enable_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PrivateRepositoryForkingEnableAuditEntry"
    [ "PrivateRepositoryForkingEnableAuditEntry" ]
    sel

(** [on_repository_visibility_change_disable_audit_entry sel] is [sel] on the objects of type [RepositoryVisibilityChangeDisableAuditEntry], and [None] on the others. *)
let on_repository_visibility_change_disable_audit_entry
    (sel :
      ('a, Types.repository_visibility_change_disable_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepositoryVisibilityChangeDisableAuditEntry"
    [ "RepositoryVisibilityChangeDisableAuditEntry" ]
    sel

(** [on_repository_visibility_change_enable_audit_entry sel] is [sel] on the objects of type [RepositoryVisibilityChangeEnableAuditEntry], and [None] on the others. *)
let on_repository_visibility_change_enable_audit_entry
    (sel :
      ('a, Types.repository_visibility_change_enable_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryVisibilityChangeEnableAuditEntry"
    [ "RepositoryVisibilityChangeEnableAuditEntry" ]
    sel

(** [on_audit_entry sel] is [sel] on the objects that implement [AuditEntry], and [None] on the others. *)
let on_audit_entry (sel : ('a, Types.audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AuditEntry"
    [
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
    ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
    ]
    sel

(** [on_organization_audit_entry_data sel] is [sel] on the objects that implement [OrganizationAuditEntryData], and [None] on the others. *)
let on_organization_audit_entry_data
    (sel : ('a, Types.organization_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationAuditEntryData"
    [
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
    ]
    sel

(** [on_repository_audit_entry_data sel] is [sel] on the objects that implement [RepositoryAuditEntryData], and [None] on the others. *)
let on_repository_audit_entry_data
    (sel : ('a, Types.repository_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryAuditEntryData"
    [
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
    ]
    sel
