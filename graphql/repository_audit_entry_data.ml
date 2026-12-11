[@@@ocaml.text
"The interface [RepositoryAuditEntryData].\n\n\
 Metadata for an audit entry with action repo.*"]

open Graphql_select

type t = Types.repository_audit_entry_data

(** The repository associated with the action *)
let repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named sel

(** The name of the repository *)
let repository_name : (string option, t) Selection.t =
  Field.scalar "repositoryName" "String" Field.named Jsont.string

(** The HTTP path for the repository *)
let repository_resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "repositoryResourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for the repository *)
let repository_url : (Types.uri option, t) Selection.t =
  Field.scalar "repositoryUrl" "URI" Field.named Uri.jsont

(** [on_org_restore_member_membership_repository_audit_entry_data sel] is [sel] on the objects of type [OrgRestoreMemberMembershipRepositoryAuditEntryData], and [None] on the others. *)
let on_org_restore_member_membership_repository_audit_entry_data
    (sel :
      ( 'a,
        Types.org_restore_member_membership_repository_audit_entry_data )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgRestoreMemberMembershipRepositoryAuditEntryData"
    [ "OrgRestoreMemberMembershipRepositoryAuditEntryData" ]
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

(** [on_repo_access_audit_entry sel] is [sel] on the objects of type [RepoAccessAuditEntry], and [None] on the others. *)
let on_repo_access_audit_entry
    (sel : ('a, Types.repo_access_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoAccessAuditEntry" [ "RepoAccessAuditEntry" ] sel

(** [on_repo_add_member_audit_entry sel] is [sel] on the objects of type [RepoAddMemberAuditEntry], and [None] on the others. *)
let on_repo_add_member_audit_entry
    (sel : ('a, Types.repo_add_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoAddMemberAuditEntry" [ "RepoAddMemberAuditEntry" ] sel

(** [on_repo_add_topic_audit_entry sel] is [sel] on the objects of type [RepoAddTopicAuditEntry], and [None] on the others. *)
let on_repo_add_topic_audit_entry
    (sel : ('a, Types.repo_add_topic_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoAddTopicAuditEntry" [ "RepoAddTopicAuditEntry" ] sel

(** [on_repo_archived_audit_entry sel] is [sel] on the objects of type [RepoArchivedAuditEntry], and [None] on the others. *)
let on_repo_archived_audit_entry
    (sel : ('a, Types.repo_archived_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoArchivedAuditEntry" [ "RepoArchivedAuditEntry" ] sel

(** [on_repo_change_merge_setting_audit_entry sel] is [sel] on the objects of type [RepoChangeMergeSettingAuditEntry], and [None] on the others. *)
let on_repo_change_merge_setting_audit_entry
    (sel : ('a, Types.repo_change_merge_setting_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoChangeMergeSettingAuditEntry"
    [ "RepoChangeMergeSettingAuditEntry" ]
    sel

(** [on_repo_config_disable_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_disable_anonymous_git_access_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_disable_anonymous_git_access_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableAnonymousGitAccessAuditEntry"
    [ "RepoConfigDisableAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_config_disable_collaborators_only_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_disable_collaborators_only_audit_entry
    (sel :
      ('a, Types.repo_config_disable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableCollaboratorsOnlyAuditEntry"
    [ "RepoConfigDisableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_disable_contributors_only_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableContributorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_disable_contributors_only_audit_entry
    (sel :
      ('a, Types.repo_config_disable_contributors_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableContributorsOnlyAuditEntry"
    [ "RepoConfigDisableContributorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_disable_sockpuppet_disallowed_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableSockpuppetDisallowedAuditEntry], and [None] on the others. *)
let on_repo_config_disable_sockpuppet_disallowed_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_disable_sockpuppet_disallowed_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableSockpuppetDisallowedAuditEntry"
    [ "RepoConfigDisableSockpuppetDisallowedAuditEntry" ]
    sel

(** [on_repo_config_enable_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_enable_anonymous_git_access_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_enable_anonymous_git_access_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableAnonymousGitAccessAuditEntry"
    [ "RepoConfigEnableAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_config_enable_collaborators_only_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_enable_collaborators_only_audit_entry
    (sel :
      ('a, Types.repo_config_enable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableCollaboratorsOnlyAuditEntry"
    [ "RepoConfigEnableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_enable_contributors_only_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableContributorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_enable_contributors_only_audit_entry
    (sel :
      ('a, Types.repo_config_enable_contributors_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableContributorsOnlyAuditEntry"
    [ "RepoConfigEnableContributorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_enable_sockpuppet_disallowed_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableSockpuppetDisallowedAuditEntry], and [None] on the others. *)
let on_repo_config_enable_sockpuppet_disallowed_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_enable_sockpuppet_disallowed_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableSockpuppetDisallowedAuditEntry"
    [ "RepoConfigEnableSockpuppetDisallowedAuditEntry" ]
    sel

(** [on_repo_config_lock_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigLockAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_lock_anonymous_git_access_audit_entry
    (sel :
      ('a, Types.repo_config_lock_anonymous_git_access_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigLockAnonymousGitAccessAuditEntry"
    [ "RepoConfigLockAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_config_unlock_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigUnlockAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_unlock_anonymous_git_access_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_unlock_anonymous_git_access_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigUnlockAnonymousGitAccessAuditEntry"
    [ "RepoConfigUnlockAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_create_audit_entry sel] is [sel] on the objects of type [RepoCreateAuditEntry], and [None] on the others. *)
let on_repo_create_audit_entry
    (sel : ('a, Types.repo_create_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoCreateAuditEntry" [ "RepoCreateAuditEntry" ] sel

(** [on_repo_destroy_audit_entry sel] is [sel] on the objects of type [RepoDestroyAuditEntry], and [None] on the others. *)
let on_repo_destroy_audit_entry
    (sel : ('a, Types.repo_destroy_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoDestroyAuditEntry" [ "RepoDestroyAuditEntry" ] sel

(** [on_repo_remove_member_audit_entry sel] is [sel] on the objects of type [RepoRemoveMemberAuditEntry], and [None] on the others. *)
let on_repo_remove_member_audit_entry
    (sel : ('a, Types.repo_remove_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoRemoveMemberAuditEntry" [ "RepoRemoveMemberAuditEntry" ] sel

(** [on_repo_remove_topic_audit_entry sel] is [sel] on the objects of type [RepoRemoveTopicAuditEntry], and [None] on the others. *)
let on_repo_remove_topic_audit_entry
    (sel : ('a, Types.repo_remove_topic_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoRemoveTopicAuditEntry" [ "RepoRemoveTopicAuditEntry" ] sel

(** [on_team_add_repository_audit_entry sel] is [sel] on the objects of type [TeamAddRepositoryAuditEntry], and [None] on the others. *)
let on_team_add_repository_audit_entry
    (sel : ('a, Types.team_add_repository_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAddRepositoryAuditEntry" [ "TeamAddRepositoryAuditEntry" ] sel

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
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepoAccessAuditEntry";
      "RepoAddMemberAuditEntry";
      "RepoAddTopicAuditEntry";
      "RepoArchivedAuditEntry";
      "RepoChangeMergeSettingAuditEntry";
      "RepoConfigDisableAnonymousGitAccessAuditEntry";
      "RepoConfigDisableCollaboratorsOnlyAuditEntry";
      "RepoConfigDisableContributorsOnlyAuditEntry";
      "RepoConfigDisableSockpuppetDisallowedAuditEntry";
      "RepoConfigEnableAnonymousGitAccessAuditEntry";
      "RepoConfigEnableCollaboratorsOnlyAuditEntry";
      "RepoConfigEnableContributorsOnlyAuditEntry";
      "RepoConfigEnableSockpuppetDisallowedAuditEntry";
      "RepoConfigLockAnonymousGitAccessAuditEntry";
      "RepoConfigUnlockAnonymousGitAccessAuditEntry";
      "RepoCreateAuditEntry";
      "RepoDestroyAuditEntry";
      "RepoRemoveMemberAuditEntry";
      "RepoRemoveTopicAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_enterprise_audit_entry_data sel] is [sel] on the objects that implement [EnterpriseAuditEntryData], and [None] on the others. *)
let on_enterprise_audit_entry_data
    (sel : ('a, Types.enterprise_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseAuditEntryData"
    [
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
    ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepoAccessAuditEntry";
      "RepoAddMemberAuditEntry";
      "RepoAddTopicAuditEntry";
      "RepoArchivedAuditEntry";
      "RepoChangeMergeSettingAuditEntry";
      "RepoConfigDisableAnonymousGitAccessAuditEntry";
      "RepoConfigDisableCollaboratorsOnlyAuditEntry";
      "RepoConfigDisableContributorsOnlyAuditEntry";
      "RepoConfigDisableSockpuppetDisallowedAuditEntry";
      "RepoConfigEnableAnonymousGitAccessAuditEntry";
      "RepoConfigEnableCollaboratorsOnlyAuditEntry";
      "RepoConfigEnableContributorsOnlyAuditEntry";
      "RepoConfigEnableSockpuppetDisallowedAuditEntry";
      "RepoConfigLockAnonymousGitAccessAuditEntry";
      "RepoConfigUnlockAnonymousGitAccessAuditEntry";
      "RepoCreateAuditEntry";
      "RepoDestroyAuditEntry";
      "RepoRemoveMemberAuditEntry";
      "RepoRemoveTopicAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_organization_audit_entry_data sel] is [sel] on the objects that implement [OrganizationAuditEntryData], and [None] on the others. *)
let on_organization_audit_entry_data
    (sel : ('a, Types.organization_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationAuditEntryData"
    [
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepoAccessAuditEntry";
      "RepoAddMemberAuditEntry";
      "RepoAddTopicAuditEntry";
      "RepoArchivedAuditEntry";
      "RepoChangeMergeSettingAuditEntry";
      "RepoConfigDisableAnonymousGitAccessAuditEntry";
      "RepoConfigDisableCollaboratorsOnlyAuditEntry";
      "RepoConfigDisableContributorsOnlyAuditEntry";
      "RepoConfigDisableSockpuppetDisallowedAuditEntry";
      "RepoConfigEnableAnonymousGitAccessAuditEntry";
      "RepoConfigEnableCollaboratorsOnlyAuditEntry";
      "RepoConfigEnableContributorsOnlyAuditEntry";
      "RepoConfigEnableSockpuppetDisallowedAuditEntry";
      "RepoConfigLockAnonymousGitAccessAuditEntry";
      "RepoConfigUnlockAnonymousGitAccessAuditEntry";
      "RepoCreateAuditEntry";
      "RepoDestroyAuditEntry";
      "RepoRemoveMemberAuditEntry";
      "RepoRemoveTopicAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_team_audit_entry_data sel] is [sel] on the objects that implement [TeamAuditEntryData], and [None] on the others. *)
let on_team_audit_entry_data
    (sel : ('a, Types.team_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAuditEntryData"
    [ "TeamAddRepositoryAuditEntry"; "TeamRemoveRepositoryAuditEntry" ]
    sel

(** [on_topic_audit_entry_data sel] is [sel] on the objects that implement [TopicAuditEntryData], and [None] on the others. *)
let on_topic_audit_entry_data
    (sel : ('a, Types.topic_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TopicAuditEntryData"
    [ "RepoAddTopicAuditEntry"; "RepoRemoveTopicAuditEntry" ]
    sel
