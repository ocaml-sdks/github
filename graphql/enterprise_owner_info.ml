(** The object type [EnterpriseOwnerInfo].

Enterprise information visible to enterprise owners or enterprise owners' personal access tokens (classic) with read:enterprise or admin:enterprise scope. *)

open Graphql_select

type t = Types.enterprise_owner_info

(** A list of all of the administrators for this enterprise.

{ul
 {- [organization_logins]: Only return members within the organizations with these logins}
 {- [query]: The search string to look for.}
 {- [role]: The role to filter by.}
 {- [order_by]: Ordering options for administrators returned from the connection.}
 {- [has_two_factor_enabled]: Only return administrators with this two-factor authentication status.

{b Upcoming Change on 2025-04-01 UTC} {b Description:} [hasTwoFactorEnabled] will be removed. Use [two_factor_method_security] instead. {b Reason:} [has_two_factor_enabled] will be removed.}
 {- [two_factor_method_security]: Only return outside collaborators with this type of two-factor authentication method.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let admins ?organization_logins ?query ?role ?order_by ?has_two_factor_enabled
    ?two_factor_method_security ?after ?before ?first ?last
    (sel : ('a, Types.enterprise_administrator_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "admins" "EnterpriseAdministratorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "organizationLogins" "[String!]" (Jsont.list Jsont.string)
          organization_logins;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "role" "EnterpriseAdministratorRole"
          Enterprise_administrator_role.jsont role;
        Field.opt "orderBy" "EnterpriseMemberOrder" Input.jsont
          (order_by : Types.enterprise_member_order option);
        Field.opt "hasTwoFactorEnabled" "Boolean" Jsont.bool
          has_two_factor_enabled;
        Field.opt "twoFactorMethodSecurity" "TwoFactorCredentialSecurityType"
          Two_factor_credential_security_type.jsont two_factor_method_security;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of users in the enterprise who currently have two-factor authentication disabled.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let affiliated_users_with_two_factor_disabled ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "affiliatedUsersWithTwoFactorDisabled" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Whether or not affiliated users with two-factor authentication disabled exist in the enterprise. *)
let affiliated_users_with_two_factor_disabled_exist : (bool, t) Selection.t =
  Field.scalar "affiliatedUsersWithTwoFactorDisabledExist" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The setting value for whether private repository forking is enabled for repositories in organizations in this enterprise. *)
let allow_private_repository_forking_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "allowPrivateRepositoryForkingSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided private repository forking setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let allow_private_repository_forking_setting_organizations ?after ?before ?first
    ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "allowPrivateRepositoryForkingSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The value for the allow private repository forking policy on the enterprise. *)
let allow_private_repository_forking_setting_policy_value :
    ( Types.enterprise_allow_private_repository_forking_policy_value option,
      t )
    Selection.t =
  Field.scalar "allowPrivateRepositoryForkingSettingPolicyValue"
    "EnterpriseAllowPrivateRepositoryForkingPolicyValue" Field.named
    Enterprise_allow_private_repository_forking_policy_value.jsont

(** The setting value for base repository permissions for organizations in this enterprise. *)
let default_repository_permission_setting :
    ( Types.enterprise_default_repository_permission_setting_value,
      t )
    Selection.t =
  Field.scalar "defaultRepositoryPermissionSetting"
    "EnterpriseDefaultRepositoryPermissionSettingValue"
    Field.(non_null named)
    Enterprise_default_repository_permission_setting_value.jsont

(** A list of enterprise organizations configured with the provided base repository permission.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The permission to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let default_repository_permission_setting_organizations ?after ?before ?first
    ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "defaultRepositoryPermissionSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "DefaultRepositoryPermissionField!"
          Default_repository_permission_field.jsont value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** A list of domains owned by the enterprise. Visible to enterprise owners or enterprise owners' personal access tokens (classic) with admin:enterprise scope.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [is_verified]: Filter whether or not the domain is verified.}
 {- [is_approved]: Filter whether or not the domain is approved.}
 {- [order_by]: Ordering options for verifiable domains returned.}} *)
let domains ?after ?before ?first ?last ?is_verified ?is_approved ?order_by
    (sel : ('a, Types.verifiable_domain_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "domains" "VerifiableDomainConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "isVerified" "Boolean" Jsont.bool is_verified;
        Field.opt "isApproved" "Boolean" Jsont.bool is_approved;
        Field.opt "orderBy" "VerifiableDomainOrder" Input.jsont
          (order_by : Types.verifiable_domain_order option);
      ]
    sel

(** Enterprise Server installations owned by the enterprise.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [connected_only]: Whether or not to only return installations discovered via GitHub Connect.}
 {- [order_by]: Ordering options for Enterprise Server installations returned.}} *)
let enterprise_server_installations ?after ?before ?first ?last ?connected_only
    ?order_by
    (sel : ('a, Types.enterprise_server_installation_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "enterpriseServerInstallations"
    "EnterpriseServerInstallationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "connectedOnly" "Boolean" Jsont.bool connected_only;
        Field.opt "orderBy" "EnterpriseServerInstallationOrder" Input.jsont
          (order_by : Types.enterprise_server_installation_order option);
      ]
    sel

(** A list of failed invitations in the enterprise.

{ul
 {- [query]: The search string to look for.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let failed_invitations ?query ?after ?before ?first ?last
    (sel : ('a, Types.enterprise_failed_invitation_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "failedInvitations" "EnterpriseFailedInvitationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The setting value for whether the enterprise has an IP allow list enabled. *)
let ip_allow_list_enabled_setting :
    (Types.ip_allow_list_enabled_setting_value, t) Selection.t =
  Field.scalar "ipAllowListEnabledSetting" "IpAllowListEnabledSettingValue"
    Field.(non_null named)
    Ip_allow_list_enabled_setting_value.jsont

(** The IP addresses that are allowed to access resources owned by the enterprise. Visible to enterprise owners or enterprise owners' personal access tokens (classic) with admin:enterprise scope.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for IP allow list entries returned.}} *)
let ip_allow_list_entries ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.ip_allow_list_entry_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "ipAllowListEntries" "IpAllowListEntryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "IpAllowListEntryOrder" Input.jsont
          (order_by : Types.ip_allow_list_entry_order option);
      ]
    sel

(** The setting value for whether the enterprise has IP allow list configuration for installed GitHub Apps enabled. *)
let ip_allow_list_for_installed_apps_enabled_setting :
    ( Types.ip_allow_list_for_installed_apps_enabled_setting_value,
      t )
    Selection.t =
  Field.scalar "ipAllowListForInstalledAppsEnabledSetting"
    "IpAllowListForInstalledAppsEnabledSettingValue"
    Field.(non_null named)
    Ip_allow_list_for_installed_apps_enabled_setting_value.jsont

(** The setting value for whether the enterprise has IP allow list user-level enforcement enabled. *)
let ip_allow_list_user_level_enforcement_enabled_setting :
    ( Types.ip_allow_list_user_level_enforcement_enabled_setting_value,
      t )
    Selection.t =
  Field.scalar "ipAllowListUserLevelEnforcementEnabledSetting"
    "IpAllowListUserLevelEnforcementEnabledSettingValue"
    Field.(non_null named)
    Ip_allow_list_user_level_enforcement_enabled_setting_value.jsont

(** Whether or not the base repository permission is currently being updated. *)
let is_updating_default_repository_permission : (bool, t) Selection.t =
  Field.scalar "isUpdatingDefaultRepositoryPermission" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether the two-factor authentication requirement is currently being enforced. *)
let is_updating_two_factor_requirement : (bool, t) Selection.t =
  Field.scalar "isUpdatingTwoFactorRequirement" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The setting value for whether organization members with admin permissions on a repository can change repository visibility. *)
let members_can_change_repository_visibility_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "membersCanChangeRepositoryVisibilitySetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided can change repository visibility setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let members_can_change_repository_visibility_setting_organizations ?after
    ?before ?first ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersCanChangeRepositoryVisibilitySettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The setting value for whether members of organizations in the enterprise can create internal repositories. *)
let members_can_create_internal_repositories_setting :
    (bool option, t) Selection.t =
  Field.scalar "membersCanCreateInternalRepositoriesSetting" "Boolean"
    Field.named Jsont.bool

(** The setting value for whether members of organizations in the enterprise can create private repositories. *)
let members_can_create_private_repositories_setting :
    (bool option, t) Selection.t =
  Field.scalar "membersCanCreatePrivateRepositoriesSetting" "Boolean"
    Field.named Jsont.bool

(** The setting value for whether members of organizations in the enterprise can create public repositories. *)
let members_can_create_public_repositories_setting :
    (bool option, t) Selection.t =
  Field.scalar "membersCanCreatePublicRepositoriesSetting" "Boolean" Field.named
    Jsont.bool

(** The setting value for whether members of organizations in the enterprise can create repositories. *)
let members_can_create_repositories_setting :
    ( Types.enterprise_members_can_create_repositories_setting_value option,
      t )
    Selection.t =
  Field.scalar "membersCanCreateRepositoriesSetting"
    "EnterpriseMembersCanCreateRepositoriesSettingValue" Field.named
    Enterprise_members_can_create_repositories_setting_value.jsont

(** A list of enterprise organizations configured with the provided repository creation setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let members_can_create_repositories_setting_organizations ?after ?before ?first
    ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersCanCreateRepositoriesSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value"
          "OrganizationMembersCanCreateRepositoriesSettingValue!"
          Organization_members_can_create_repositories_setting_value.jsont value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The setting value for whether members with admin permissions for repositories can delete issues. *)
let members_can_delete_issues_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "membersCanDeleteIssuesSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided members can delete issues setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let members_can_delete_issues_setting_organizations ?after ?before ?first ?last
    ~value ?order_by (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersCanDeleteIssuesSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The setting value for whether members with admin permissions for repositories can delete or transfer repositories. *)
let members_can_delete_repositories_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "membersCanDeleteRepositoriesSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided members can delete repositories setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let members_can_delete_repositories_setting_organizations ?after ?before ?first
    ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersCanDeleteRepositoriesSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The setting value for whether members of organizations in the enterprise can invite outside collaborators. *)
let members_can_invite_collaborators_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "membersCanInviteCollaboratorsSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided members can invite collaborators setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let members_can_invite_collaborators_setting_organizations ?after ?before ?first
    ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersCanInviteCollaboratorsSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** Indicates whether members of this enterprise's organizations can purchase additional services for those organizations. *)
let members_can_make_purchases_setting :
    (Types.enterprise_members_can_make_purchases_setting_value, t) Selection.t =
  Field.scalar "membersCanMakePurchasesSetting"
    "EnterpriseMembersCanMakePurchasesSettingValue"
    Field.(non_null named)
    Enterprise_members_can_make_purchases_setting_value.jsont

(** The setting value for whether members with admin permissions for repositories can update protected branches. *)
let members_can_update_protected_branches_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "membersCanUpdateProtectedBranchesSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided members can update protected branches setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let members_can_update_protected_branches_setting_organizations ?after ?before
    ?first ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersCanUpdateProtectedBranchesSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The setting value for whether members can view dependency insights. *)
let members_can_view_dependency_insights_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "membersCanViewDependencyInsightsSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided members can view dependency insights setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let members_can_view_dependency_insights_setting_organizations ?after ?before
    ?first ?last ~value ?order_by
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersCanViewDependencyInsightsSettingOrganizations"
    "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** Indicates if email notification delivery for this enterprise is restricted to verified or approved domains. *)
let notification_delivery_restriction_enabled_setting :
    (Types.notification_restriction_setting_value, t) Selection.t =
  Field.scalar "notificationDeliveryRestrictionEnabledSetting"
    "NotificationRestrictionSettingValue"
    Field.(non_null named)
    Notification_restriction_setting_value.jsont

(** The OIDC Identity Provider for the enterprise. *)
let oidc_provider (sel : ('a, Types.oidc_provider) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "oidcProvider" "OIDCProvider" Field.named sel

(** The setting value for whether organization projects are enabled for organizations in this enterprise. *)
let organization_projects_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "organizationProjectsSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided organization projects setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let organization_projects_setting_organizations ?after ?before ?first ?last
    ~value ?order_by (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "organizationProjectsSettingOrganizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** A list of outside collaborators across the repositories in the enterprise.

{ul
 {- [login]: The login of one specific outside collaborator.}
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for outside collaborators returned from the connection.}
 {- [visibility]: Only return outside collaborators on repositories with this visibility.}
 {- [has_two_factor_enabled]: Only return outside collaborators with this two-factor authentication status.

{b Upcoming Change on 2025-04-01 UTC} {b Description:} [hasTwoFactorEnabled] will be removed. Use [two_factor_method_security] instead. {b Reason:} [has_two_factor_enabled] will be removed.}
 {- [two_factor_method_security]: Only return outside collaborators with this type of two-factor authentication method.}
 {- [organization_logins]: Only return outside collaborators within the organizations with these logins}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let outside_collaborators ?login ?query ?order_by ?visibility
    ?has_two_factor_enabled ?two_factor_method_security ?organization_logins
    ?after ?before ?first ?last
    (sel : ('a, Types.enterprise_outside_collaborator_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "outsideCollaborators" "EnterpriseOutsideCollaboratorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "login" "String" Jsont.string login;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "EnterpriseMemberOrder" Input.jsont
          (order_by : Types.enterprise_member_order option);
        Field.opt "visibility" "RepositoryVisibility"
          Repository_visibility.jsont visibility;
        Field.opt "hasTwoFactorEnabled" "Boolean" Jsont.bool
          has_two_factor_enabled;
        Field.opt "twoFactorMethodSecurity" "TwoFactorCredentialSecurityType"
          Two_factor_credential_security_type.jsont two_factor_method_security;
        Field.opt "organizationLogins" "[String!]" (Jsont.list Jsont.string)
          organization_logins;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of pending administrator invitations for the enterprise.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for pending enterprise administrator invitations returned from the connection.}
 {- [role]: The role to filter by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pending_admin_invitations ?query ?order_by ?role ?after ?before ?first ?last
    (sel :
      ('a, Types.enterprise_administrator_invitation_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pendingAdminInvitations"
    "EnterpriseAdministratorInvitationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "EnterpriseAdministratorInvitationOrder" Input.jsont
          (order_by : Types.enterprise_administrator_invitation_order option);
        Field.opt "role" "EnterpriseAdministratorRole"
          Enterprise_administrator_role.jsont role;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of pending collaborator invitations across the repositories in the enterprise.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for pending repository collaborator invitations returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pending_collaborator_invitations ?query ?order_by ?after ?before ?first
    ?last (sel : ('a, Types.repository_invitation_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pendingCollaboratorInvitations" "RepositoryInvitationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "RepositoryInvitationOrder" Input.jsont
          (order_by : Types.repository_invitation_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of pending member invitations for organizations in the enterprise.

{ul
 {- [query]: The search string to look for.}
 {- [organization_logins]: Only return invitations within the organizations with these logins}
 {- [invitation_source]: Only return invitations matching this invitation source}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pending_member_invitations ?query ?organization_logins ?invitation_source
    ?after ?before ?first ?last
    (sel :
      ('a, Types.enterprise_pending_member_invitation_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pendingMemberInvitations"
    "EnterprisePendingMemberInvitationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "organizationLogins" "[String!]" (Jsont.list Jsont.string)
          organization_logins;
        Field.opt "invitationSource" "OrganizationInvitationSource"
          Organization_invitation_source.jsont invitation_source;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of pending unaffiliated member invitations for the enterprise.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for pending enterprise member invitations returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pending_unaffiliated_member_invitations ?query ?order_by ?after ?before
    ?first ?last
    (sel : ('a, Types.enterprise_member_invitation_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pendingUnaffiliatedMemberInvitations"
    "EnterpriseMemberInvitationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "EnterpriseMemberInvitationOrder" Input.jsont
          (order_by : Types.enterprise_member_invitation_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The setting value for whether deploy keys are enabled for repositories in organizations in this enterprise. *)
let repository_deploy_key_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "repositoryDeployKeySetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided deploy keys setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let repository_deploy_key_setting_organizations ?after ?before ?first ?last
    ~value ?order_by (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositoryDeployKeySettingOrganizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The setting value for whether repository projects are enabled in this enterprise. *)
let repository_projects_setting :
    (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
  Field.scalar "repositoryProjectsSetting"
    "EnterpriseEnabledDisabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_disabled_setting_value.jsont

(** A list of enterprise organizations configured with the provided repository projects setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let repository_projects_setting_organizations ?after ?before ?first ?last ~value
    ?order_by (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositoryProjectsSettingOrganizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** The SAML Identity Provider for the enterprise. *)
let saml_identity_provider
    (sel : ('a, Types.enterprise_identity_provider) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "samlIdentityProvider" "EnterpriseIdentityProvider" Field.named sel

(** A list of enterprise organizations configured with the SAML single sign-on setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let saml_identity_provider_setting_organizations ?after ?before ?first ?last
    ~value ?order_by (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "samlIdentityProviderSettingOrganizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "IdentityProviderConfigurationState!"
          Identity_provider_configuration_state.jsont value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel

(** A list of members with a support entitlement.

{ul
 {- [order_by]: Ordering options for support entitlement users returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let support_entitlements ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.enterprise_member_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "supportEntitlements" "EnterpriseMemberConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "EnterpriseMemberOrder" Input.jsont
          (order_by : Types.enterprise_member_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

include (
  struct
    let team_discussions_setting :
        (Types.enterprise_enabled_disabled_setting_value, t) Selection.t =
      Field.scalar "teamDiscussionsSetting"
        "EnterpriseEnabledDisabledSettingValue"
        Field.(non_null named)
        Enterprise_enabled_disabled_setting_value.jsont
  end :
    sig
      val team_discussions_setting :
        (Types.enterprise_enabled_disabled_setting_value, t) Selection.t
      [@@ocaml.deprecated
        "The Team Discussions feature is deprecated in favor of Organization \
         Discussions. Follow the guide at \
         https://github.blog/changelog/2023-02-08-sunset-notice-team-discussions/ \
         to find a suitable replacement. Removal on 2024-07-01 UTC."]
      (** The setting value for whether team discussions are enabled for organizations in this enterprise. *)
    end)

(** The setting value for what methods of two-factor authentication the enterprise prevents its users from having. *)
let two_factor_disallowed_methods_setting :
    (Types.enterprise_disallowed_methods_setting_value, t) Selection.t =
  Field.scalar "twoFactorDisallowedMethodsSetting"
    "EnterpriseDisallowedMethodsSettingValue"
    Field.(non_null named)
    Enterprise_disallowed_methods_setting_value.jsont

(** The setting value for whether the enterprise requires two-factor authentication for its organizations and users. *)
let two_factor_required_setting :
    (Types.enterprise_enabled_setting_value, t) Selection.t =
  Field.scalar "twoFactorRequiredSetting" "EnterpriseEnabledSettingValue"
    Field.(non_null named)
    Enterprise_enabled_setting_value.jsont

(** A list of enterprise organizations configured with the two-factor authentication setting value.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [value]: The setting value to find organizations for.}
 {- [order_by]: Ordering options for organizations with this setting.}} *)
let two_factor_required_setting_organizations ?after ?before ?first ?last ~value
    ?order_by (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "twoFactorRequiredSettingOrganizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "value" "Boolean!" Jsont.bool value;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
      ]
    sel
