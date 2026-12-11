(** The union [OrganizationAuditEntry].

An audit entry in an organization audit log. *)

open Graphql_select

type t = Types.organization_audit_entry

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

(** [on_oauth_application_create_audit_entry sel] is [sel] on the objects of type [OauthApplicationCreateAuditEntry], and [None] on the others. *)
let on_oauth_application_create_audit_entry
    (sel : ('a, Types.oauth_application_create_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OauthApplicationCreateAuditEntry"
    [ "OauthApplicationCreateAuditEntry" ]
    sel

(** [on_org_add_billing_manager_audit_entry sel] is [sel] on the objects of type [OrgAddBillingManagerAuditEntry], and [None] on the others. *)
let on_org_add_billing_manager_audit_entry
    (sel : ('a, Types.org_add_billing_manager_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgAddBillingManagerAuditEntry"
    [ "OrgAddBillingManagerAuditEntry" ]
    sel

(** [on_org_add_member_audit_entry sel] is [sel] on the objects of type [OrgAddMemberAuditEntry], and [None] on the others. *)
let on_org_add_member_audit_entry
    (sel : ('a, Types.org_add_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgAddMemberAuditEntry" [ "OrgAddMemberAuditEntry" ] sel

(** [on_org_block_user_audit_entry sel] is [sel] on the objects of type [OrgBlockUserAuditEntry], and [None] on the others. *)
let on_org_block_user_audit_entry
    (sel : ('a, Types.org_block_user_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgBlockUserAuditEntry" [ "OrgBlockUserAuditEntry" ] sel

(** [on_org_config_disable_collaborators_only_audit_entry sel] is [sel] on the objects of type [OrgConfigDisableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_org_config_disable_collaborators_only_audit_entry
    (sel :
      ('a, Types.org_config_disable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "OrgConfigDisableCollaboratorsOnlyAuditEntry"
    [ "OrgConfigDisableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_org_config_enable_collaborators_only_audit_entry sel] is [sel] on the objects of type [OrgConfigEnableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_org_config_enable_collaborators_only_audit_entry
    (sel :
      ('a, Types.org_config_enable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "OrgConfigEnableCollaboratorsOnlyAuditEntry"
    [ "OrgConfigEnableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_org_create_audit_entry sel] is [sel] on the objects of type [OrgCreateAuditEntry], and [None] on the others. *)
let on_org_create_audit_entry
    (sel : ('a, Types.org_create_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgCreateAuditEntry" [ "OrgCreateAuditEntry" ] sel

(** [on_org_disable_oauth_app_restrictions_audit_entry sel] is [sel] on the objects of type [OrgDisableOauthAppRestrictionsAuditEntry], and [None] on the others. *)
let on_org_disable_oauth_app_restrictions_audit_entry
    (sel :
      ('a, Types.org_disable_oauth_app_restrictions_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgDisableOauthAppRestrictionsAuditEntry"
    [ "OrgDisableOauthAppRestrictionsAuditEntry" ]
    sel

(** [on_org_disable_saml_audit_entry sel] is [sel] on the objects of type [OrgDisableSamlAuditEntry], and [None] on the others. *)
let on_org_disable_saml_audit_entry
    (sel : ('a, Types.org_disable_saml_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgDisableSamlAuditEntry" [ "OrgDisableSamlAuditEntry" ] sel

(** [on_org_disable_two_factor_requirement_audit_entry sel] is [sel] on the objects of type [OrgDisableTwoFactorRequirementAuditEntry], and [None] on the others. *)
let on_org_disable_two_factor_requirement_audit_entry
    (sel :
      ('a, Types.org_disable_two_factor_requirement_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgDisableTwoFactorRequirementAuditEntry"
    [ "OrgDisableTwoFactorRequirementAuditEntry" ]
    sel

(** [on_org_enable_oauth_app_restrictions_audit_entry sel] is [sel] on the objects of type [OrgEnableOauthAppRestrictionsAuditEntry], and [None] on the others. *)
let on_org_enable_oauth_app_restrictions_audit_entry
    (sel :
      ('a, Types.org_enable_oauth_app_restrictions_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgEnableOauthAppRestrictionsAuditEntry"
    [ "OrgEnableOauthAppRestrictionsAuditEntry" ]
    sel

(** [on_org_enable_saml_audit_entry sel] is [sel] on the objects of type [OrgEnableSamlAuditEntry], and [None] on the others. *)
let on_org_enable_saml_audit_entry
    (sel : ('a, Types.org_enable_saml_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgEnableSamlAuditEntry" [ "OrgEnableSamlAuditEntry" ] sel

(** [on_org_enable_two_factor_requirement_audit_entry sel] is [sel] on the objects of type [OrgEnableTwoFactorRequirementAuditEntry], and [None] on the others. *)
let on_org_enable_two_factor_requirement_audit_entry
    (sel :
      ('a, Types.org_enable_two_factor_requirement_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgEnableTwoFactorRequirementAuditEntry"
    [ "OrgEnableTwoFactorRequirementAuditEntry" ]
    sel

(** [on_org_invite_member_audit_entry sel] is [sel] on the objects of type [OrgInviteMemberAuditEntry], and [None] on the others. *)
let on_org_invite_member_audit_entry
    (sel : ('a, Types.org_invite_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgInviteMemberAuditEntry" [ "OrgInviteMemberAuditEntry" ] sel

(** [on_org_invite_to_business_audit_entry sel] is [sel] on the objects of type [OrgInviteToBusinessAuditEntry], and [None] on the others. *)
let on_org_invite_to_business_audit_entry
    (sel : ('a, Types.org_invite_to_business_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgInviteToBusinessAuditEntry"
    [ "OrgInviteToBusinessAuditEntry" ]
    sel

(** [on_org_oauth_app_access_approved_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessApprovedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_approved_audit_entry
    (sel : ('a, Types.org_oauth_app_access_approved_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessApprovedAuditEntry"
    [ "OrgOauthAppAccessApprovedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_blocked_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessBlockedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_blocked_audit_entry
    (sel : ('a, Types.org_oauth_app_access_blocked_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessBlockedAuditEntry"
    [ "OrgOauthAppAccessBlockedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_denied_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessDeniedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_denied_audit_entry
    (sel : ('a, Types.org_oauth_app_access_denied_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessDeniedAuditEntry"
    [ "OrgOauthAppAccessDeniedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_requested_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessRequestedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_requested_audit_entry
    (sel : ('a, Types.org_oauth_app_access_requested_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessRequestedAuditEntry"
    [ "OrgOauthAppAccessRequestedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_unblocked_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessUnblockedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_unblocked_audit_entry
    (sel : ('a, Types.org_oauth_app_access_unblocked_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessUnblockedAuditEntry"
    [ "OrgOauthAppAccessUnblockedAuditEntry" ]
    sel

(** [on_org_remove_billing_manager_audit_entry sel] is [sel] on the objects of type [OrgRemoveBillingManagerAuditEntry], and [None] on the others. *)
let on_org_remove_billing_manager_audit_entry
    (sel : ('a, Types.org_remove_billing_manager_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgRemoveBillingManagerAuditEntry"
    [ "OrgRemoveBillingManagerAuditEntry" ]
    sel

(** [on_org_remove_member_audit_entry sel] is [sel] on the objects of type [OrgRemoveMemberAuditEntry], and [None] on the others. *)
let on_org_remove_member_audit_entry
    (sel : ('a, Types.org_remove_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgRemoveMemberAuditEntry" [ "OrgRemoveMemberAuditEntry" ] sel

(** [on_org_remove_outside_collaborator_audit_entry sel] is [sel] on the objects of type [OrgRemoveOutsideCollaboratorAuditEntry], and [None] on the others. *)
let on_org_remove_outside_collaborator_audit_entry
    (sel : ('a, Types.org_remove_outside_collaborator_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "OrgRemoveOutsideCollaboratorAuditEntry"
    [ "OrgRemoveOutsideCollaboratorAuditEntry" ]
    sel

(** [on_org_restore_member_audit_entry sel] is [sel] on the objects of type [OrgRestoreMemberAuditEntry], and [None] on the others. *)
let on_org_restore_member_audit_entry
    (sel : ('a, Types.org_restore_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgRestoreMemberAuditEntry" [ "OrgRestoreMemberAuditEntry" ] sel

(** [on_org_unblock_user_audit_entry sel] is [sel] on the objects of type [OrgUnblockUserAuditEntry], and [None] on the others. *)
let on_org_unblock_user_audit_entry
    (sel : ('a, Types.org_unblock_user_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgUnblockUserAuditEntry" [ "OrgUnblockUserAuditEntry" ] sel

(** [on_org_update_default_repository_permission_audit_entry sel] is [sel] on the objects of type [OrgUpdateDefaultRepositoryPermissionAuditEntry], and [None] on the others. *)
let on_org_update_default_repository_permission_audit_entry
    (sel :
      ( 'a,
        Types.org_update_default_repository_permission_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgUpdateDefaultRepositoryPermissionAuditEntry"
    [ "OrgUpdateDefaultRepositoryPermissionAuditEntry" ]
    sel

(** [on_org_update_member_audit_entry sel] is [sel] on the objects of type [OrgUpdateMemberAuditEntry], and [None] on the others. *)
let on_org_update_member_audit_entry
    (sel : ('a, Types.org_update_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgUpdateMemberAuditEntry" [ "OrgUpdateMemberAuditEntry" ] sel

(** [on_org_update_member_repository_creation_permission_audit_entry sel] is [sel] on the objects of type [OrgUpdateMemberRepositoryCreationPermissionAuditEntry], and [None] on the others. *)
let on_org_update_member_repository_creation_permission_audit_entry
    (sel :
      ( 'a,
        Types.org_update_member_repository_creation_permission_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgUpdateMemberRepositoryCreationPermissionAuditEntry"
    [ "OrgUpdateMemberRepositoryCreationPermissionAuditEntry" ]
    sel

(** [on_org_update_member_repository_invitation_permission_audit_entry sel] is [sel] on the objects of type [OrgUpdateMemberRepositoryInvitationPermissionAuditEntry], and [None] on the others. *)
let on_org_update_member_repository_invitation_permission_audit_entry
    (sel :
      ( 'a,
        Types.org_update_member_repository_invitation_permission_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry"
    [ "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry" ]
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
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "OauthApplicationCreateAuditEntry";
      "OrgAddBillingManagerAuditEntry";
      "OrgAddMemberAuditEntry";
      "OrgBlockUserAuditEntry";
      "OrgConfigDisableCollaboratorsOnlyAuditEntry";
      "OrgConfigEnableCollaboratorsOnlyAuditEntry";
      "OrgCreateAuditEntry";
      "OrgDisableOauthAppRestrictionsAuditEntry";
      "OrgDisableSamlAuditEntry";
      "OrgDisableTwoFactorRequirementAuditEntry";
      "OrgEnableOauthAppRestrictionsAuditEntry";
      "OrgEnableSamlAuditEntry";
      "OrgEnableTwoFactorRequirementAuditEntry";
      "OrgInviteMemberAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
      "OrgRemoveBillingManagerAuditEntry";
      "OrgRemoveMemberAuditEntry";
      "OrgRemoveOutsideCollaboratorAuditEntry";
      "OrgRestoreMemberAuditEntry";
      "OrgUnblockUserAuditEntry";
      "OrgUpdateDefaultRepositoryPermissionAuditEntry";
      "OrgUpdateMemberAuditEntry";
      "OrgUpdateMemberRepositoryCreationPermissionAuditEntry";
      "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry";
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
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_enterprise_audit_entry_data sel] is [sel] on the objects that implement [EnterpriseAuditEntryData], and [None] on the others. *)
let on_enterprise_audit_entry_data
    (sel : ('a, Types.enterprise_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseAuditEntryData"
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
      "OauthApplicationCreateAuditEntry";
      "OrgAddBillingManagerAuditEntry";
      "OrgAddMemberAuditEntry";
      "OrgBlockUserAuditEntry";
      "OrgConfigDisableCollaboratorsOnlyAuditEntry";
      "OrgConfigEnableCollaboratorsOnlyAuditEntry";
      "OrgCreateAuditEntry";
      "OrgDisableOauthAppRestrictionsAuditEntry";
      "OrgDisableSamlAuditEntry";
      "OrgDisableTwoFactorRequirementAuditEntry";
      "OrgEnableOauthAppRestrictionsAuditEntry";
      "OrgEnableSamlAuditEntry";
      "OrgEnableTwoFactorRequirementAuditEntry";
      "OrgInviteMemberAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
      "OrgRemoveBillingManagerAuditEntry";
      "OrgRemoveMemberAuditEntry";
      "OrgRemoveOutsideCollaboratorAuditEntry";
      "OrgRestoreMemberAuditEntry";
      "OrgUnblockUserAuditEntry";
      "OrgUpdateDefaultRepositoryPermissionAuditEntry";
      "OrgUpdateMemberAuditEntry";
      "OrgUpdateMemberRepositoryCreationPermissionAuditEntry";
      "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry";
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
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_oauth_application_audit_entry_data sel] is [sel] on the objects that implement [OauthApplicationAuditEntryData], and [None] on the others. *)
let on_oauth_application_audit_entry_data
    (sel : ('a, Types.oauth_application_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OauthApplicationAuditEntryData"
    [
      "OauthApplicationCreateAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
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
      "OauthApplicationCreateAuditEntry";
      "OrgAddBillingManagerAuditEntry";
      "OrgAddMemberAuditEntry";
      "OrgBlockUserAuditEntry";
      "OrgConfigDisableCollaboratorsOnlyAuditEntry";
      "OrgConfigEnableCollaboratorsOnlyAuditEntry";
      "OrgCreateAuditEntry";
      "OrgDisableOauthAppRestrictionsAuditEntry";
      "OrgDisableSamlAuditEntry";
      "OrgDisableTwoFactorRequirementAuditEntry";
      "OrgEnableOauthAppRestrictionsAuditEntry";
      "OrgEnableSamlAuditEntry";
      "OrgEnableTwoFactorRequirementAuditEntry";
      "OrgInviteMemberAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
      "OrgRemoveBillingManagerAuditEntry";
      "OrgRemoveMemberAuditEntry";
      "OrgRemoveOutsideCollaboratorAuditEntry";
      "OrgRestoreMemberAuditEntry";
      "OrgUnblockUserAuditEntry";
      "OrgUpdateDefaultRepositoryPermissionAuditEntry";
      "OrgUpdateMemberAuditEntry";
      "OrgUpdateMemberRepositoryCreationPermissionAuditEntry";
      "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry";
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
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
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
    [
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_topic_audit_entry_data sel] is [sel] on the objects that implement [TopicAuditEntryData], and [None] on the others. *)
let on_topic_audit_entry_data
    (sel : ('a, Types.topic_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TopicAuditEntryData"
    [ "RepoAddTopicAuditEntry"; "RepoRemoveTopicAuditEntry" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(members_can_delete_repos_clear_audit_entry :
       ('a, Types.members_can_delete_repos_clear_audit_entry) Selection.t option)
    ?(members_can_delete_repos_disable_audit_entry :
       ('a, Types.members_can_delete_repos_disable_audit_entry) Selection.t
       option)
    ?(members_can_delete_repos_enable_audit_entry :
       ('a, Types.members_can_delete_repos_enable_audit_entry) Selection.t
       option)
    ?(oauth_application_create_audit_entry :
       ('a, Types.oauth_application_create_audit_entry) Selection.t option)
    ?(org_add_billing_manager_audit_entry :
       ('a, Types.org_add_billing_manager_audit_entry) Selection.t option)
    ?(org_add_member_audit_entry :
       ('a, Types.org_add_member_audit_entry) Selection.t option)
    ?(org_block_user_audit_entry :
       ('a, Types.org_block_user_audit_entry) Selection.t option)
    ?(org_config_disable_collaborators_only_audit_entry :
       ('a, Types.org_config_disable_collaborators_only_audit_entry) Selection.t
       option)
    ?(org_config_enable_collaborators_only_audit_entry :
       ('a, Types.org_config_enable_collaborators_only_audit_entry) Selection.t
       option)
    ?(org_create_audit_entry :
       ('a, Types.org_create_audit_entry) Selection.t option)
    ?(org_disable_oauth_app_restrictions_audit_entry :
       ('a, Types.org_disable_oauth_app_restrictions_audit_entry) Selection.t
       option)
    ?(org_disable_saml_audit_entry :
       ('a, Types.org_disable_saml_audit_entry) Selection.t option)
    ?(org_disable_two_factor_requirement_audit_entry :
       ('a, Types.org_disable_two_factor_requirement_audit_entry) Selection.t
       option)
    ?(org_enable_oauth_app_restrictions_audit_entry :
       ('a, Types.org_enable_oauth_app_restrictions_audit_entry) Selection.t
       option)
    ?(org_enable_saml_audit_entry :
       ('a, Types.org_enable_saml_audit_entry) Selection.t option)
    ?(org_enable_two_factor_requirement_audit_entry :
       ('a, Types.org_enable_two_factor_requirement_audit_entry) Selection.t
       option)
    ?(org_invite_member_audit_entry :
       ('a, Types.org_invite_member_audit_entry) Selection.t option)
    ?(org_invite_to_business_audit_entry :
       ('a, Types.org_invite_to_business_audit_entry) Selection.t option)
    ?(org_oauth_app_access_approved_audit_entry :
       ('a, Types.org_oauth_app_access_approved_audit_entry) Selection.t option)
    ?(org_oauth_app_access_blocked_audit_entry :
       ('a, Types.org_oauth_app_access_blocked_audit_entry) Selection.t option)
    ?(org_oauth_app_access_denied_audit_entry :
       ('a, Types.org_oauth_app_access_denied_audit_entry) Selection.t option)
    ?(org_oauth_app_access_requested_audit_entry :
       ('a, Types.org_oauth_app_access_requested_audit_entry) Selection.t option)
    ?(org_oauth_app_access_unblocked_audit_entry :
       ('a, Types.org_oauth_app_access_unblocked_audit_entry) Selection.t option)
    ?(org_remove_billing_manager_audit_entry :
       ('a, Types.org_remove_billing_manager_audit_entry) Selection.t option)
    ?(org_remove_member_audit_entry :
       ('a, Types.org_remove_member_audit_entry) Selection.t option)
    ?(org_remove_outside_collaborator_audit_entry :
       ('a, Types.org_remove_outside_collaborator_audit_entry) Selection.t
       option)
    ?(org_restore_member_audit_entry :
       ('a, Types.org_restore_member_audit_entry) Selection.t option)
    ?(org_unblock_user_audit_entry :
       ('a, Types.org_unblock_user_audit_entry) Selection.t option)
    ?(org_update_default_repository_permission_audit_entry :
       ( 'a,
         Types.org_update_default_repository_permission_audit_entry )
       Selection.t
       option)
    ?(org_update_member_audit_entry :
       ('a, Types.org_update_member_audit_entry) Selection.t option)
    ?(org_update_member_repository_creation_permission_audit_entry :
       ( 'a,
         Types.org_update_member_repository_creation_permission_audit_entry )
       Selection.t
       option)
    ?(org_update_member_repository_invitation_permission_audit_entry :
       ( 'a,
         Types.org_update_member_repository_invitation_permission_audit_entry
       )
       Selection.t
       option)
    ?(private_repository_forking_disable_audit_entry :
       ('a, Types.private_repository_forking_disable_audit_entry) Selection.t
       option)
    ?(private_repository_forking_enable_audit_entry :
       ('a, Types.private_repository_forking_enable_audit_entry) Selection.t
       option)
    ?(repo_access_audit_entry :
       ('a, Types.repo_access_audit_entry) Selection.t option)
    ?(repo_add_member_audit_entry :
       ('a, Types.repo_add_member_audit_entry) Selection.t option)
    ?(repo_add_topic_audit_entry :
       ('a, Types.repo_add_topic_audit_entry) Selection.t option)
    ?(repo_archived_audit_entry :
       ('a, Types.repo_archived_audit_entry) Selection.t option)
    ?(repo_change_merge_setting_audit_entry :
       ('a, Types.repo_change_merge_setting_audit_entry) Selection.t option)
    ?(repo_config_disable_anonymous_git_access_audit_entry :
       ( 'a,
         Types.repo_config_disable_anonymous_git_access_audit_entry )
       Selection.t
       option)
    ?(repo_config_disable_collaborators_only_audit_entry :
       ( 'a,
         Types.repo_config_disable_collaborators_only_audit_entry )
       Selection.t
       option)
    ?(repo_config_disable_contributors_only_audit_entry :
       ('a, Types.repo_config_disable_contributors_only_audit_entry) Selection.t
       option)
    ?(repo_config_disable_sockpuppet_disallowed_audit_entry :
       ( 'a,
         Types.repo_config_disable_sockpuppet_disallowed_audit_entry )
       Selection.t
       option)
    ?(repo_config_enable_anonymous_git_access_audit_entry :
       ( 'a,
         Types.repo_config_enable_anonymous_git_access_audit_entry )
       Selection.t
       option)
    ?(repo_config_enable_collaborators_only_audit_entry :
       ('a, Types.repo_config_enable_collaborators_only_audit_entry) Selection.t
       option)
    ?(repo_config_enable_contributors_only_audit_entry :
       ('a, Types.repo_config_enable_contributors_only_audit_entry) Selection.t
       option)
    ?(repo_config_enable_sockpuppet_disallowed_audit_entry :
       ( 'a,
         Types.repo_config_enable_sockpuppet_disallowed_audit_entry )
       Selection.t
       option)
    ?(repo_config_lock_anonymous_git_access_audit_entry :
       ('a, Types.repo_config_lock_anonymous_git_access_audit_entry) Selection.t
       option)
    ?(repo_config_unlock_anonymous_git_access_audit_entry :
       ( 'a,
         Types.repo_config_unlock_anonymous_git_access_audit_entry )
       Selection.t
       option)
    ?(repo_create_audit_entry :
       ('a, Types.repo_create_audit_entry) Selection.t option)
    ?(repo_destroy_audit_entry :
       ('a, Types.repo_destroy_audit_entry) Selection.t option)
    ?(repo_remove_member_audit_entry :
       ('a, Types.repo_remove_member_audit_entry) Selection.t option)
    ?(repo_remove_topic_audit_entry :
       ('a, Types.repo_remove_topic_audit_entry) Selection.t option)
    ?(repository_visibility_change_disable_audit_entry :
       ('a, Types.repository_visibility_change_disable_audit_entry) Selection.t
       option)
    ?(repository_visibility_change_enable_audit_entry :
       ('a, Types.repository_visibility_change_enable_audit_entry) Selection.t
       option)
    ?(team_add_member_audit_entry :
       ('a, Types.team_add_member_audit_entry) Selection.t option)
    ?(team_add_repository_audit_entry :
       ('a, Types.team_add_repository_audit_entry) Selection.t option)
    ?(team_change_parent_team_audit_entry :
       ('a, Types.team_change_parent_team_audit_entry) Selection.t option)
    ?(team_remove_member_audit_entry :
       ('a, Types.team_remove_member_audit_entry) Selection.t option)
    ?(team_remove_repository_audit_entry :
       ('a, Types.team_remove_repository_audit_entry) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "MembersCanDeleteReposClearAuditEntry"
           [ "MembersCanDeleteReposClearAuditEntry" ])
        members_can_delete_repos_clear_audit_entry;
      Option.map
        (Field.case "MembersCanDeleteReposDisableAuditEntry"
           [ "MembersCanDeleteReposDisableAuditEntry" ])
        members_can_delete_repos_disable_audit_entry;
      Option.map
        (Field.case "MembersCanDeleteReposEnableAuditEntry"
           [ "MembersCanDeleteReposEnableAuditEntry" ])
        members_can_delete_repos_enable_audit_entry;
      Option.map
        (Field.case "OauthApplicationCreateAuditEntry"
           [ "OauthApplicationCreateAuditEntry" ])
        oauth_application_create_audit_entry;
      Option.map
        (Field.case "OrgAddBillingManagerAuditEntry"
           [ "OrgAddBillingManagerAuditEntry" ])
        org_add_billing_manager_audit_entry;
      Option.map
        (Field.case "OrgAddMemberAuditEntry" [ "OrgAddMemberAuditEntry" ])
        org_add_member_audit_entry;
      Option.map
        (Field.case "OrgBlockUserAuditEntry" [ "OrgBlockUserAuditEntry" ])
        org_block_user_audit_entry;
      Option.map
        (Field.case "OrgConfigDisableCollaboratorsOnlyAuditEntry"
           [ "OrgConfigDisableCollaboratorsOnlyAuditEntry" ])
        org_config_disable_collaborators_only_audit_entry;
      Option.map
        (Field.case "OrgConfigEnableCollaboratorsOnlyAuditEntry"
           [ "OrgConfigEnableCollaboratorsOnlyAuditEntry" ])
        org_config_enable_collaborators_only_audit_entry;
      Option.map
        (Field.case "OrgCreateAuditEntry" [ "OrgCreateAuditEntry" ])
        org_create_audit_entry;
      Option.map
        (Field.case "OrgDisableOauthAppRestrictionsAuditEntry"
           [ "OrgDisableOauthAppRestrictionsAuditEntry" ])
        org_disable_oauth_app_restrictions_audit_entry;
      Option.map
        (Field.case "OrgDisableSamlAuditEntry" [ "OrgDisableSamlAuditEntry" ])
        org_disable_saml_audit_entry;
      Option.map
        (Field.case "OrgDisableTwoFactorRequirementAuditEntry"
           [ "OrgDisableTwoFactorRequirementAuditEntry" ])
        org_disable_two_factor_requirement_audit_entry;
      Option.map
        (Field.case "OrgEnableOauthAppRestrictionsAuditEntry"
           [ "OrgEnableOauthAppRestrictionsAuditEntry" ])
        org_enable_oauth_app_restrictions_audit_entry;
      Option.map
        (Field.case "OrgEnableSamlAuditEntry" [ "OrgEnableSamlAuditEntry" ])
        org_enable_saml_audit_entry;
      Option.map
        (Field.case "OrgEnableTwoFactorRequirementAuditEntry"
           [ "OrgEnableTwoFactorRequirementAuditEntry" ])
        org_enable_two_factor_requirement_audit_entry;
      Option.map
        (Field.case "OrgInviteMemberAuditEntry" [ "OrgInviteMemberAuditEntry" ])
        org_invite_member_audit_entry;
      Option.map
        (Field.case "OrgInviteToBusinessAuditEntry"
           [ "OrgInviteToBusinessAuditEntry" ])
        org_invite_to_business_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessApprovedAuditEntry"
           [ "OrgOauthAppAccessApprovedAuditEntry" ])
        org_oauth_app_access_approved_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessBlockedAuditEntry"
           [ "OrgOauthAppAccessBlockedAuditEntry" ])
        org_oauth_app_access_blocked_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessDeniedAuditEntry"
           [ "OrgOauthAppAccessDeniedAuditEntry" ])
        org_oauth_app_access_denied_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessRequestedAuditEntry"
           [ "OrgOauthAppAccessRequestedAuditEntry" ])
        org_oauth_app_access_requested_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessUnblockedAuditEntry"
           [ "OrgOauthAppAccessUnblockedAuditEntry" ])
        org_oauth_app_access_unblocked_audit_entry;
      Option.map
        (Field.case "OrgRemoveBillingManagerAuditEntry"
           [ "OrgRemoveBillingManagerAuditEntry" ])
        org_remove_billing_manager_audit_entry;
      Option.map
        (Field.case "OrgRemoveMemberAuditEntry" [ "OrgRemoveMemberAuditEntry" ])
        org_remove_member_audit_entry;
      Option.map
        (Field.case "OrgRemoveOutsideCollaboratorAuditEntry"
           [ "OrgRemoveOutsideCollaboratorAuditEntry" ])
        org_remove_outside_collaborator_audit_entry;
      Option.map
        (Field.case "OrgRestoreMemberAuditEntry"
           [ "OrgRestoreMemberAuditEntry" ])
        org_restore_member_audit_entry;
      Option.map
        (Field.case "OrgUnblockUserAuditEntry" [ "OrgUnblockUserAuditEntry" ])
        org_unblock_user_audit_entry;
      Option.map
        (Field.case "OrgUpdateDefaultRepositoryPermissionAuditEntry"
           [ "OrgUpdateDefaultRepositoryPermissionAuditEntry" ])
        org_update_default_repository_permission_audit_entry;
      Option.map
        (Field.case "OrgUpdateMemberAuditEntry" [ "OrgUpdateMemberAuditEntry" ])
        org_update_member_audit_entry;
      Option.map
        (Field.case "OrgUpdateMemberRepositoryCreationPermissionAuditEntry"
           [ "OrgUpdateMemberRepositoryCreationPermissionAuditEntry" ])
        org_update_member_repository_creation_permission_audit_entry;
      Option.map
        (Field.case "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry"
           [ "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry" ])
        org_update_member_repository_invitation_permission_audit_entry;
      Option.map
        (Field.case "PrivateRepositoryForkingDisableAuditEntry"
           [ "PrivateRepositoryForkingDisableAuditEntry" ])
        private_repository_forking_disable_audit_entry;
      Option.map
        (Field.case "PrivateRepositoryForkingEnableAuditEntry"
           [ "PrivateRepositoryForkingEnableAuditEntry" ])
        private_repository_forking_enable_audit_entry;
      Option.map
        (Field.case "RepoAccessAuditEntry" [ "RepoAccessAuditEntry" ])
        repo_access_audit_entry;
      Option.map
        (Field.case "RepoAddMemberAuditEntry" [ "RepoAddMemberAuditEntry" ])
        repo_add_member_audit_entry;
      Option.map
        (Field.case "RepoAddTopicAuditEntry" [ "RepoAddTopicAuditEntry" ])
        repo_add_topic_audit_entry;
      Option.map
        (Field.case "RepoArchivedAuditEntry" [ "RepoArchivedAuditEntry" ])
        repo_archived_audit_entry;
      Option.map
        (Field.case "RepoChangeMergeSettingAuditEntry"
           [ "RepoChangeMergeSettingAuditEntry" ])
        repo_change_merge_setting_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableAnonymousGitAccessAuditEntry"
           [ "RepoConfigDisableAnonymousGitAccessAuditEntry" ])
        repo_config_disable_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableCollaboratorsOnlyAuditEntry"
           [ "RepoConfigDisableCollaboratorsOnlyAuditEntry" ])
        repo_config_disable_collaborators_only_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableContributorsOnlyAuditEntry"
           [ "RepoConfigDisableContributorsOnlyAuditEntry" ])
        repo_config_disable_contributors_only_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableSockpuppetDisallowedAuditEntry"
           [ "RepoConfigDisableSockpuppetDisallowedAuditEntry" ])
        repo_config_disable_sockpuppet_disallowed_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableAnonymousGitAccessAuditEntry"
           [ "RepoConfigEnableAnonymousGitAccessAuditEntry" ])
        repo_config_enable_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableCollaboratorsOnlyAuditEntry"
           [ "RepoConfigEnableCollaboratorsOnlyAuditEntry" ])
        repo_config_enable_collaborators_only_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableContributorsOnlyAuditEntry"
           [ "RepoConfigEnableContributorsOnlyAuditEntry" ])
        repo_config_enable_contributors_only_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableSockpuppetDisallowedAuditEntry"
           [ "RepoConfigEnableSockpuppetDisallowedAuditEntry" ])
        repo_config_enable_sockpuppet_disallowed_audit_entry;
      Option.map
        (Field.case "RepoConfigLockAnonymousGitAccessAuditEntry"
           [ "RepoConfigLockAnonymousGitAccessAuditEntry" ])
        repo_config_lock_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoConfigUnlockAnonymousGitAccessAuditEntry"
           [ "RepoConfigUnlockAnonymousGitAccessAuditEntry" ])
        repo_config_unlock_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoCreateAuditEntry" [ "RepoCreateAuditEntry" ])
        repo_create_audit_entry;
      Option.map
        (Field.case "RepoDestroyAuditEntry" [ "RepoDestroyAuditEntry" ])
        repo_destroy_audit_entry;
      Option.map
        (Field.case "RepoRemoveMemberAuditEntry"
           [ "RepoRemoveMemberAuditEntry" ])
        repo_remove_member_audit_entry;
      Option.map
        (Field.case "RepoRemoveTopicAuditEntry" [ "RepoRemoveTopicAuditEntry" ])
        repo_remove_topic_audit_entry;
      Option.map
        (Field.case "RepositoryVisibilityChangeDisableAuditEntry"
           [ "RepositoryVisibilityChangeDisableAuditEntry" ])
        repository_visibility_change_disable_audit_entry;
      Option.map
        (Field.case "RepositoryVisibilityChangeEnableAuditEntry"
           [ "RepositoryVisibilityChangeEnableAuditEntry" ])
        repository_visibility_change_enable_audit_entry;
      Option.map
        (Field.case "TeamAddMemberAuditEntry" [ "TeamAddMemberAuditEntry" ])
        team_add_member_audit_entry;
      Option.map
        (Field.case "TeamAddRepositoryAuditEntry"
           [ "TeamAddRepositoryAuditEntry" ])
        team_add_repository_audit_entry;
      Option.map
        (Field.case "TeamChangeParentTeamAuditEntry"
           [ "TeamChangeParentTeamAuditEntry" ])
        team_change_parent_team_audit_entry;
      Option.map
        (Field.case "TeamRemoveMemberAuditEntry"
           [ "TeamRemoveMemberAuditEntry" ])
        team_remove_member_audit_entry;
      Option.map
        (Field.case "TeamRemoveRepositoryAuditEntry"
           [ "TeamRemoveRepositoryAuditEntry" ])
        team_remove_repository_audit_entry;
    ]
