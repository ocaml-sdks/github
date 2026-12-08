(** The object type [Organization].

An account on GitHub, with one or more owners, that has repositories, members and teams. *)

open Graphql_select

type t = Types.organization

(** The announcement banner set on this organization, if any. Only visible to members of the organization's enterprise. *)
let announcement_banner (sel : ('a, Types.announcement_banner) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "announcementBanner" "AnnouncementBanner" Field.named sel

(** Determine if this repository owner has any items that can be pinned to their profile.

{ul
 {- [type_]: Filter to only a particular kind of pinnable item.}} *)
let any_pinnable_items ?type_ () : (bool, t) Selection.t =
  Field.scalar "anyPinnableItems" "Boolean"
    Field.(non_null named)
    ~args:[ Field.opt "type" "PinnableItemType" Pinnable_item_type.jsont type_ ]
    Jsont.bool

(** Identifies the date and time when the organization was archived. *)
let archived_at : (Ptime.t option, t) Selection.t =
  Field.scalar "archivedAt" "DateTime" Field.named Scalar.date_time

include (
  struct
    let audit_log ?after ?before ?first ?last ?query ?order_by
        (sel : ('a, Types.organization_audit_entry_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "auditLog" "OrganizationAuditEntryConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
            Field.opt "query" "String" Jsont.string query;
            Field.opt "orderBy" "AuditLogOrder" Input.jsont
              (order_by : Types.audit_log_order option);
          ]
        sel
  end :
    sig
      val audit_log :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ?query:string ->
        ?order_by:Types.audit_log_order ->
        ('a, Types.organization_audit_entry_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** Audit log entries of the organization

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: The query string to filter audit entries}
 {- [order_by]: Ordering options for the returned audit log entries.}} *)
    end)

(** A URL pointing to the organization's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The effective runner configuration that Copilot code review uses. Requires organization Copilot read permissions. *)
let copilot_code_review_runner_configuration
    (sel :
      ( 'a,
        Types.organization_copilot_code_review_runner_configuration )
      Selection.t) : ('a option, t) Selection.t =
  Field.obj "copilotCodeReviewRunnerConfiguration"
    "OrganizationCopilotCodeReviewRunnerConfiguration" Field.named sel

(** The organization's Copilot code review settings. Requires organization Copilot read permissions. *)
let copilot_code_review_settings
    (sel : ('a, Types.organization_copilot_code_review_settings) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "copilotCodeReviewSettings" "OrganizationCopilotCodeReviewSettings"
    Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The organization's public profile description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The organization's public profile description rendered to HTML. *)
let description_html : (string option, t) Selection.t =
  Field.scalar "descriptionHTML" "String" Field.named Jsont.string

(** A list of domains owned by the organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [is_verified]: Filter by if the domain is verified.}
 {- [is_approved]: Filter by if the domain is approved.}
 {- [order_by]: Ordering options for verifiable domains returned.}} *)
let domains ?after ?before ?first ?last ?is_verified ?is_approved ?order_by
    (sel : ('a, Types.verifiable_domain_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "domains" "VerifiableDomainConnection" Field.named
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

(** The organization's public email. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** A list of owners of the organization's enterprise account.

{ul
 {- [query]: The search string to look for.}
 {- [organization_role]: The organization role to filter by.}
 {- [order_by]: Ordering options for enterprise owners returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let enterprise_owners ?query ?organization_role ?order_by ?after ?before ?first
    ?last
    (sel : ('a, Types.organization_enterprise_owner_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "enterpriseOwners" "OrganizationEnterpriseOwnerConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "organizationRole" "RoleInOrganization"
          Role_in_organization.jsont organization_role;
        Field.opt "orderBy" "OrgEnterpriseOwnerOrder" Input.jsont
          (order_by : Types.org_enterprise_owner_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The estimated next GitHub Sponsors payout for this user/organization in cents (USD). *)
let estimated_next_sponsors_payout_in_cents : (int64, t) Selection.t =
  Field.scalar "estimatedNextSponsorsPayoutInCents" "Int"
    Field.(non_null named)
    Scalar.int

(** True if this user/organization has a GitHub Sponsors listing. *)
let has_sponsors_listing : (bool, t) Selection.t =
  Field.scalar "hasSponsorsListing" "Boolean" Field.(non_null named) Jsont.bool

(** The Node ID of the Organization object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Innersource security vulnerabilities scoped to this organization.

{ul
 {- [order_by]: Ordering options for the returned vulnerabilities.}
 {- [ecosystem]: An ecosystem to filter vulnerabilities by.}
 {- [package]: A package name to filter vulnerabilities by.}
 {- [severities]: A list of severities to filter vulnerabilities by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let innersource_vulnerabilities ?order_by ?ecosystem ?package ?severities ?after
    ?before ?first ?last
    (sel : ('a, Types.security_vulnerability_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "innersourceVulnerabilities" "SecurityVulnerabilityConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "SecurityVulnerabilityOrder" Input.jsont
          (order_by : Types.security_vulnerability_order option);
        Field.opt "ecosystem" "SecurityAdvisoryEcosystem"
          Security_advisory_ecosystem.jsont ecosystem;
        Field.opt "package" "String" Jsont.string package;
        Field.opt "severities" "[SecurityAdvisorySeverity!]"
          (Jsont.list Security_advisory_severity.jsont)
          severities;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The interaction ability settings for this organization. *)
let interaction_ability
    (sel : ('a, Types.repository_interaction_ability) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "interactionAbility" "RepositoryInteractionAbility" Field.named sel

(** The setting value for whether the organization has an IP allow list enabled. *)
let ip_allow_list_enabled_setting :
    (Types.ip_allow_list_enabled_setting_value, t) Selection.t =
  Field.scalar "ipAllowListEnabledSetting" "IpAllowListEnabledSettingValue"
    Field.(non_null named)
    Ip_allow_list_enabled_setting_value.jsont

(** The IP addresses that are allowed to access resources owned by the organization.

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

(** The setting value for whether the organization has IP allow list configuration for installed GitHub Apps enabled. *)
let ip_allow_list_for_installed_apps_enabled_setting :
    ( Types.ip_allow_list_for_installed_apps_enabled_setting_value,
      t )
    Selection.t =
  Field.scalar "ipAllowListForInstalledAppsEnabledSetting"
    "IpAllowListForInstalledAppsEnabledSettingValue"
    Field.(non_null named)
    Ip_allow_list_for_installed_apps_enabled_setting_value.jsont

(** Whether the given account is sponsoring this user/organization.

{ul
 {- [account_login]: The target account's login.}} *)
let is_sponsored_by ~account_login : (bool, t) Selection.t =
  Field.scalar "isSponsoredBy" "Boolean"
    Field.(non_null named)
    ~args:[ Field.arg "accountLogin" "String!" Jsont.string account_login ]
    Jsont.bool

(** True if the viewer is sponsored by this user/organization. *)
let is_sponsoring_viewer : (bool, t) Selection.t =
  Field.scalar "isSponsoringViewer" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the organization has verified its profile email and website. *)
let is_verified : (bool, t) Selection.t =
  Field.scalar "isVerified" "Boolean" Field.(non_null named) Jsont.bool

(** A list of the organization's issue fields

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for issue fields returned from the connection.}} *)
let issue_fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.issue_fields_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueFields" "IssueFieldsConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "IssueFieldOrder" Input.jsont
          (order_by : Types.issue_field_order option);
      ]
    sel

(** A list of the organization's issue types

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for issue types returned from the connection.}} *)
let issue_types ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.issue_type_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueTypes" "IssueTypeConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "IssueTypeOrder" Input.jsont
          (order_by : Types.issue_type_order option);
      ]
    sel

(** Showcases a selection of repositories and gists that the profile owner has either curated or that have been selected automatically based on popularity. *)
let item_showcase (sel : ('a, Types.profile_item_showcase) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "itemShowcase" "ProfileItemShowcase" Field.(non_null named) sel

(** Calculate how much each sponsor has ever paid total to this maintainer via GitHub Sponsors. Does not include sponsorships paid via Patreon.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for results returned from the connection.}} *)
let lifetime_received_sponsorship_values ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.sponsor_and_lifetime_value_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "lifetimeReceivedSponsorshipValues"
    "SponsorAndLifetimeValueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "SponsorAndLifetimeValueOrder" Input.jsont
          (order_by : Types.sponsor_and_lifetime_value_order option);
      ]
    sel

(** The organization's public profile location. *)
let location : (string option, t) Selection.t =
  Field.scalar "location" "String" Field.named Jsont.string

(** The organization's login name. *)
let login : (string, t) Selection.t =
  Field.scalar "login" "String" Field.(non_null named) Jsont.string

(** A list of all mannequins for this organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [login]: Filter mannequins by login.}
 {- [order_by]: Ordering options for mannequins returned from the connection.}} *)
let mannequins ?after ?before ?first ?last ?login ?order_by
    (sel : ('a, Types.mannequin_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "mannequins" "MannequinConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "login" "String" Jsont.string login;
        Field.opt "orderBy" "MannequinOrder" Input.jsont
          (order_by : Types.mannequin_order option);
      ]
    sel

(** Get the status messages members of this entity have set that are either public or visible only to the organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for user statuses returned from the connection.}} *)
let member_statuses ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.user_status_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "memberStatuses" "UserStatusConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "UserStatusOrder" Input.jsont
          (order_by : Types.user_status_order option);
      ]
    sel

(** Members can fork private repositories in this organization *)
let members_can_fork_private_repositories : (bool, t) Selection.t =
  Field.scalar "membersCanForkPrivateRepositories" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** A list of users who are members of this organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let members_with_role ?after ?before ?first ?last
    (sel : ('a, Types.organization_member_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "membersWithRole" "OrganizationMemberConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The estimated monthly GitHub Sponsors income for this user/organization in cents (USD). *)
let monthly_estimated_sponsors_income_in_cents : (int64, t) Selection.t =
  Field.scalar "monthlyEstimatedSponsorsIncomeInCents" "Int"
    Field.(non_null named)
    Scalar.int

(** The organization's public profile name. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The HTTP path creating a new team *)
let new_team_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "newTeamResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL creating a new team *)
let new_team_url : (Types.uri, t) Selection.t =
  Field.scalar "newTeamUrl" "URI" Field.(non_null named) Uri.jsont

(** Indicates if email notification delivery for this organization is restricted to verified or approved domains. *)
let notification_delivery_restriction_enabled_setting :
    (Types.notification_restriction_setting_value, t) Selection.t =
  Field.scalar "notificationDeliveryRestrictionEnabledSetting"
    "NotificationRestrictionSettingValue"
    Field.(non_null named)
    Notification_restriction_setting_value.jsont

(** The billing email for the organization. *)
let organization_billing_email : (string option, t) Selection.t =
  Field.scalar "organizationBillingEmail" "String" Field.named Jsont.string

(** The configured and effective Copilot code review policy. Requires organization Copilot read permissions. *)
let organization_copilot_code_review_policy
    (sel : ('a, Types.organization_copilot_code_review_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "organizationCopilotCodeReviewPolicy"
    "OrganizationCopilotCodeReviewPolicy" Field.named sel

(** A list of packages under the owner.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [names]: Find packages by their names.}
 {- [repository_id]: Find packages in a repository by ID.}
 {- [package_type]: Filter registry package by type.}
 {- [order_by]: Ordering of the returned packages.}} *)
let packages ?after ?before ?first ?last ?names ?repository_id ?package_type
    ?order_by (sel : ('a, Types.package_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "packages" "PackageConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "names" "[String]" (Jsont.list Jsont.string) names;
        Field.opt "repositoryId" "ID" Id.jsont repository_id;
        Field.opt "packageType" "PackageType" Package_type.jsont package_type;
        Field.opt "orderBy" "PackageOrder" Input.jsont
          (order_by : Types.package_order option);
      ]
    sel

(** A list of users who have been invited to join this organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pending_members ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "pendingMembers" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of repositories and gists this profile owner can pin to their profile.

{ul
 {- [types]: Filter the types of pinnable items that are returned.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pinnable_items ?types ?after ?before ?first ?last
    (sel : ('a, Types.pinnable_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pinnableItems" "PinnableItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "types" "[PinnableItemType!]"
          (Jsont.list Pinnable_item_type.jsont)
          types;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** An ordered list of issue fields pinned to issues when no type is selected.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: The order in which to return pinned issue fields.}} *)
let pinned_issue_fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.issue_fields_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pinnedIssueFields" "IssueFieldsConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "PinnedIssueFieldOrder" Input.jsont
          (order_by : Types.pinned_issue_field_order option);
      ]
    sel

(** A list of repositories and gists this profile owner has pinned to their profile

{ul
 {- [types]: Filter the types of pinned items that are returned.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pinned_items ?types ?after ?before ?first ?last
    (sel : ('a, Types.pinnable_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pinnedItems" "PinnableItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "types" "[PinnableItemType!]"
          (Jsont.list Pinnable_item_type.jsont)
          types;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Returns how many more items this profile owner can pin to their profile. *)
let pinned_items_remaining : (int, t) Selection.t =
  Field.scalar "pinnedItemsRemaining" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The planning statuses issues in the organization's repositories can be in, or null when issue statuses aren't available. Planning statuses are returned in display order. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let planning_statuses ?after ?before ?first ?last
    (sel : ('a, Types.planning_status_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "planningStatuses" "PlanningStatusConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

include (
  struct
    let project ~number (sel : ('a, Types.project) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "project" "Project" Field.named
        ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
        sel
  end :
    sig
      val project :
        number:int ->
        ('a, Types.project) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Find project by number.

{ul
 {- [number]: The project number to find.}} *)
    end)

(** Find a project by number.

{ul
 {- [number]: The project number.}} *)
let project_v2 ~number (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "projectV2" "ProjectV2" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

include (
  struct
    let projects ?order_by ?search ?states ?after ?before ?first ?last
        (sel : ('a, Types.project_connection) Selection.t) : ('a, t) Selection.t
        =
      Field.obj "projects" "ProjectConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "orderBy" "ProjectOrder" Input.jsont
              (order_by : Types.project_order option);
            Field.opt "search" "String" Jsont.string search;
            Field.opt "states" "[ProjectState!]"
              (Jsont.list Project_state.jsont)
              states;
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
          ]
        sel
  end :
    sig
      val projects :
        ?order_by:Types.project_order ->
        ?search:string ->
        ?states:Types.project_state list ->
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ('a, Types.project_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** A list of projects under the owner.

{ul
 {- [order_by]: Ordering options for projects returned from the connection}
 {- [search]: Query to search projects by, currently only searching by name.}
 {- [states]: A list of states to filter the projects by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
    end)

(** The HTTP path listing organization's projects *)
let projects_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "projectsResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL listing organization's projects *)
let projects_url : (Types.uri, t) Selection.t =
  Field.scalar "projectsUrl" "URI" Field.(non_null named) Uri.jsont

(** A list of projects under the owner.

{ul
 {- [query]: A project to search for under the owner.}
 {- [order_by]: How to order the returned projects.}
 {- [min_permission_level]: Filter projects based on user role.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let projects_v2 ?query ?order_by ?min_permission_level ?after ?before ?first
    ?last (sel : ('a, Types.project_v2_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "projectsV2" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "ProjectV2Order" Input.jsont
          (order_by : Types.project_v2_order option);
        Field.opt "minPermissionLevel" "ProjectV2PermissionLevel"
          Project_v2_permission_level.jsont min_permission_level;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Recent projects that this user has modified in the context of the owner.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let recent_projects ?after ?before ?first ?last
    (sel : ('a, Types.project_v2_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "recentProjects" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of repositories that the user owns.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy. Internal repositories are considered private; consider using the visibility argument if only internal repositories are needed. Cannot be combined with the visibility argument.}
 {- [visibility]: If non-null, filters repositories according to visibility. Cannot be combined with the privacy argument.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [affiliations]: Array of viewer's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the current viewer owns.}
 {- [owner_affiliations]: Array of owner's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the organization or user being viewed owns.}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues_enabled]: If non-null, filters repositories according to whether they have issues enabled}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [is_archived]: If non-null, filters repositories according to whether they are archived and not maintained}
 {- [is_fork]: If non-null, filters repositories according to whether they are forks of another repository}} *)
let repositories ?privacy ?visibility ?order_by ?affiliations
    ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?before ?first
    ?last ?is_archived ?is_fork
    (sel : ('a, Types.repository_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repositories" "RepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "privacy" "RepositoryPrivacy" Repository_privacy.jsont privacy;
        Field.opt "visibility" "RepositoryVisibility"
          Repository_visibility.jsont visibility;
        Field.opt "orderBy" "RepositoryOrder" Input.jsont
          (order_by : Types.repository_order option);
        Field.opt "affiliations" "[RepositoryAffiliation]"
          (Jsont.list Repository_affiliation.jsont)
          affiliations;
        Field.opt "ownerAffiliations" "[RepositoryAffiliation]"
          (Jsont.list Repository_affiliation.jsont)
          owner_affiliations;
        Field.opt "isLocked" "Boolean" Jsont.bool is_locked;
        Field.opt "hasIssuesEnabled" "Boolean" Jsont.bool has_issues_enabled;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "isArchived" "Boolean" Jsont.bool is_archived;
        Field.opt "isFork" "Boolean" Jsont.bool is_fork;
      ]
    sel

(** Find Repository.

{ul
 {- [name]: Name of Repository to find.}
 {- [follow_renames]: Follow repository renames. If disabled, a repository referenced by its old name will return an error.}} *)
let repository ~name ?follow_renames (sel : ('a, Types.repository) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named
    ~args:
      [
        Field.arg "name" "String!" Jsont.string name;
        Field.opt "followRenames" "Boolean" Jsont.bool follow_renames;
      ]
    sel

(** A list of custom properties for this organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let repository_custom_properties ?after ?before ?first ?last
    (sel : ('a, Types.repository_custom_property_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryCustomProperties" "RepositoryCustomPropertyConnection"
    Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Returns a single custom property from the current organization by name.

{ul
 {- [property_name]: The name of the custom property to be returned.}} *)
let repository_custom_property ~property_name
    (sel : ('a, Types.repository_custom_property) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryCustomProperty" "RepositoryCustomProperty" Field.named
    ~args:[ Field.arg "propertyName" "String!" Jsont.string property_name ]
    sel

(** Discussion comments this user has authored.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [repository_id]: Filter discussion comments to only those in a specific repository.}
 {- [only_answers]: Filter discussion comments to only those that were marked as the answer}} *)
let repository_discussion_comments ?after ?before ?first ?last ?repository_id
    ?only_answers (sel : ('a, Types.discussion_comment_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "repositoryDiscussionComments" "DiscussionCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "repositoryId" "ID" Id.jsont repository_id;
        Field.opt "onlyAnswers" "Boolean" Jsont.bool only_answers;
      ]
    sel

(** Discussions this user has started.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for discussions returned from the connection.}
 {- [repository_id]: Filter discussions to only those in a specific repository.}
 {- [answered]: Filter discussions to only those that have been answered or not. Defaults to including both answered and unanswered discussions.}
 {- [states]: A list of states to filter the discussions by.}} *)
let repository_discussions ?after ?before ?first ?last ?order_by ?repository_id
    ?answered ?states (sel : ('a, Types.discussion_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositoryDiscussions" "DiscussionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "DiscussionOrder" Input.jsont
          (order_by : Types.discussion_order option);
        Field.opt "repositoryId" "ID" Id.jsont repository_id;
        Field.opt "answered" "Boolean" Jsont.bool answered;
        Field.opt "states" "[DiscussionState!]"
          (Jsont.list Discussion_state.jsont)
          states;
      ]
    sel

(** A list of all repository migrations for this organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [state]: Filter repository migrations by state.}
 {- [repository_name]: Filter repository migrations by repository name.}
 {- [order_by]: Ordering options for repository migrations returned.}} *)
let repository_migrations ?after ?before ?first ?last ?state ?repository_name
    ?order_by (sel : ('a, Types.repository_migration_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositoryMigrations" "RepositoryMigrationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "state" "MigrationState" Migration_state.jsont state;
        Field.opt "repositoryName" "String" Jsont.string repository_name;
        Field.opt "orderBy" "RepositoryMigrationOrder" Input.jsont
          (order_by : Types.repository_migration_order option);
      ]
    sel

(** When true the organization requires all members, billing managers, and outside collaborators to enable two-factor authentication. *)
let requires_two_factor_authentication : (bool option, t) Selection.t =
  Field.scalar "requiresTwoFactorAuthentication" "Boolean" Field.named
    Jsont.bool

(** The HTTP path for this organization. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Returns a single ruleset from the current organization by ID.

{ul
 {- [database_id]: The ID of the ruleset to be returned.}
 {- [include_parents]: Include rulesets configured at higher levels that apply to this organization.}} *)
let ruleset ~database_id ?include_parents
    (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "ruleset" "RepositoryRuleset" Field.named
    ~args:
      [
        Field.arg "databaseId" "Int!" Scalar.int database_id;
        Field.opt "includeParents" "Boolean" Jsont.bool include_parents;
      ]
    sel

(** A list of rulesets for this organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [include_parents]: Return rulesets configured at higher levels that apply to this organization}
 {- [targets]: Return rulesets that apply to the specified target}} *)
let rulesets ?after ?before ?first ?last ?include_parents ?targets
    (sel : ('a, Types.repository_ruleset_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "rulesets" "RepositoryRulesetConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "includeParents" "Boolean" Jsont.bool include_parents;
        Field.opt "targets" "[RepositoryRulesetTarget!]"
          (Jsont.list Repository_ruleset_target.jsont)
          targets;
      ]
    sel

(** The Organization's SAML identity provider. Visible to (1) organization owners, (2) organization owners' personal access tokens (classic) with read:org or admin:org scope, (3) GitHub App with an installation token with read or write access to members. *)
let saml_identity_provider
    (sel : ('a, Types.organization_identity_provider) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "samlIdentityProvider" "OrganizationIdentityProvider" Field.named
    sel

(** List of users and organizations this entity is sponsoring.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the users and organizations returned from the connection.}} *)
let sponsoring ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.sponsor_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "sponsoring" "SponsorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "SponsorOrder" Input.jsont
          (order_by : Types.sponsor_order option);
      ]
    sel

(** List of sponsors for this user or organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [tier_id]: If given, will filter for sponsors at the given tier. Will only return sponsors whose tier the viewer is permitted to see.}
 {- [order_by]: Ordering options for sponsors returned from the connection.}} *)
let sponsors ?after ?before ?first ?last ?tier_id ?order_by
    (sel : ('a, Types.sponsor_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "sponsors" "SponsorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "tierId" "ID" Id.jsont tier_id;
        Field.opt "orderBy" "SponsorOrder" Input.jsont
          (order_by : Types.sponsor_order option);
      ]
    sel

(** Events involving this sponsorable, such as new sponsorships.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [period]: Filter activities returned to only those that occurred in the most recent specified time period. Set to ALL to avoid filtering by when the activity occurred. Will be ignored if [since] or [until] is given.}
 {- [since]: Filter activities to those that occurred on or after this time.}
 {- [until]: Filter activities to those that occurred before this time.}
 {- [order_by]: Ordering options for activity returned from the connection.}
 {- [actions]: Filter activities to only the specified actions.}
 {- [include_as_sponsor]: Whether to include those events where this sponsorable acted as the sponsor. Defaults to only including events where this sponsorable was the recipient of a sponsorship.}
 {- [include_private]: Whether or not to include private activities in the result set. Defaults to including public and private activities.}} *)
let sponsors_activities ?after ?before ?first ?last ?period ?since ?until
    ?order_by ?actions ?include_as_sponsor ?include_private
    (sel : ('a, Types.sponsors_activity_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorsActivities" "SponsorsActivityConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "period" "SponsorsActivityPeriod"
          Sponsors_activity_period.jsont period;
        Field.opt "since" "DateTime" Scalar.date_time since;
        Field.opt "until" "DateTime" Scalar.date_time until;
        Field.opt "orderBy" "SponsorsActivityOrder" Input.jsont
          (order_by : Types.sponsors_activity_order option);
        Field.opt "actions" "[SponsorsActivityAction!]"
          (Jsont.list Sponsors_activity_action.jsont)
          actions;
        Field.opt "includeAsSponsor" "Boolean" Jsont.bool include_as_sponsor;
        Field.opt "includePrivate" "Boolean" Jsont.bool include_private;
      ]
    sel

(** The GitHub Sponsors listing for this user or organization. *)
let sponsors_listing (sel : ('a, Types.sponsors_listing) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "sponsorsListing" "SponsorsListing" Field.named sel

(** The sponsorship from the viewer to this user/organization; that is, the sponsorship where you're the sponsor.

{ul
 {- [active_only]: Whether to return the sponsorship only if it's still active. Pass false to get the viewer's sponsorship back even if it has been cancelled.}} *)
let sponsorship_for_viewer_as_sponsor ?active_only
    (sel : ('a, Types.sponsorship) Selection.t) : ('a option, t) Selection.t =
  Field.obj "sponsorshipForViewerAsSponsor" "Sponsorship" Field.named
    ~args:[ Field.opt "activeOnly" "Boolean" Jsont.bool active_only ]
    sel

(** The sponsorship from this user/organization to the viewer; that is, the sponsorship you're receiving.

{ul
 {- [active_only]: Whether to return the sponsorship only if it's still active. Pass false to get the sponsorship back even if it has been cancelled.}} *)
let sponsorship_for_viewer_as_sponsorable ?active_only
    (sel : ('a, Types.sponsorship) Selection.t) : ('a option, t) Selection.t =
  Field.obj "sponsorshipForViewerAsSponsorable" "Sponsorship" Field.named
    ~args:[ Field.opt "activeOnly" "Boolean" Jsont.bool active_only ]
    sel

(** List of sponsorship updates sent from this sponsorable to sponsors.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for sponsorship updates returned from the connection.}} *)
let sponsorship_newsletters ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.sponsorship_newsletter_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorshipNewsletters" "SponsorshipNewsletterConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "SponsorshipNewsletterOrder" Input.jsont
          (order_by : Types.sponsorship_newsletter_order option);
      ]
    sel

(** The sponsorships where this user or organization is the maintainer receiving the funds.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [include_private]: Whether or not to include private sponsorships in the result set}
 {- [order_by]: Ordering options for sponsorships returned from this connection. If left blank, the sponsorships will be ordered based on relevancy to the viewer.}
 {- [active_only]: Whether to include only sponsorships that are active right now, versus all sponsorships this maintainer has ever received.}} *)
let sponsorships_as_maintainer ?after ?before ?first ?last ?include_private
    ?order_by ?active_only
    (sel : ('a, Types.sponsorship_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "sponsorshipsAsMaintainer" "SponsorshipConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "includePrivate" "Boolean" Jsont.bool include_private;
        Field.opt "orderBy" "SponsorshipOrder" Input.jsont
          (order_by : Types.sponsorship_order option);
        Field.opt "activeOnly" "Boolean" Jsont.bool active_only;
      ]
    sel

(** The sponsorships where this user or organization is the funder.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for sponsorships returned from this connection. If left blank, the sponsorships will be ordered based on relevancy to the viewer.}
 {- [maintainer_logins]: Filter sponsorships returned to those for the specified maintainers. That is, the recipient of the sponsorship is a user or organization with one of the given logins.}
 {- [active_only]: Whether to include only sponsorships that are active right now, versus all sponsorships this sponsor has ever made.}} *)
let sponsorships_as_sponsor ?after ?before ?first ?last ?order_by
    ?maintainer_logins ?active_only
    (sel : ('a, Types.sponsorship_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "sponsorshipsAsSponsor" "SponsorshipConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "SponsorshipOrder" Input.jsont
          (order_by : Types.sponsorship_order option);
        Field.opt "maintainerLogins" "[String!]" (Jsont.list Jsont.string)
          maintainer_logins;
        Field.opt "activeOnly" "Boolean" Jsont.bool active_only;
      ]
    sel

(** Find an organization's team by its slug.

{ul
 {- [slug]: The name or slug of the team to find.}} *)
let team ~slug (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "team" "Team" Field.named
    ~args:[ Field.arg "slug" "String!" Jsont.string slug ]
    sel

(** A list of teams in this organization.

{ul
 {- [privacy]: If non-null, filters teams according to privacy}
 {- [notification_setting]: If non-null, filters teams according to notification setting}
 {- [role]: If non-null, filters teams according to whether the viewer is an admin or member on team}
 {- [query]: If non-null, filters teams with query on team name and team slug}
 {- [user_logins]: User logins to filter by}
 {- [order_by]: Ordering options for teams returned from the connection}
 {- [ldap_mapped]: If true, filters teams that are mapped to an LDAP Group (Enterprise only)}
 {- [root_teams_only]: If true, restrict to only root teams}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let teams ?privacy ?notification_setting ?role ?query ?user_logins ?order_by
    ?ldap_mapped ?root_teams_only ?after ?before ?first ?last
    (sel : ('a, Types.team_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "teams" "TeamConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "privacy" "TeamPrivacy" Team_privacy.jsont privacy;
        Field.opt "notificationSetting" "TeamNotificationSetting"
          Team_notification_setting.jsont notification_setting;
        Field.opt "role" "TeamRole" Team_role.jsont role;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "userLogins" "[String!]" (Jsont.list Jsont.string) user_logins;
        Field.opt "orderBy" "TeamOrder" Input.jsont
          (order_by : Types.team_order option);
        Field.opt "ldapMapped" "Boolean" Jsont.bool ldap_mapped;
        Field.opt "rootTeamsOnly" "Boolean" Jsont.bool root_teams_only;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The HTTP path listing organization's teams *)
let teams_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "teamsResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL listing organization's teams *)
let teams_url : (Types.uri, t) Selection.t =
  Field.scalar "teamsUrl" "URI" Field.(non_null named) Uri.jsont

(** The amount in United States cents (e.g., 500 = $5.00 USD) that this entity has spent on GitHub to fund sponsorships. Only returns a value when viewed by the user themselves or by a user who can manage sponsorships for the requested organization.

{ul
 {- [since]: Filter payments to those that occurred on or after this time.}
 {- [until]: Filter payments to those that occurred before this time.}
 {- [sponsorable_logins]: Filter payments to those made to the users or organizations with the specified usernames.}} *)
let total_sponsorship_amount_as_sponsor_in_cents ?since ?until
    ?sponsorable_logins () : (int64 option, t) Selection.t =
  Field.scalar "totalSponsorshipAmountAsSponsorInCents" "Int" Field.named
    ~args:
      [
        Field.opt "since" "DateTime" Scalar.date_time since;
        Field.opt "until" "DateTime" Scalar.date_time until;
        Field.opt "sponsorableLogins" "[String!]" (Jsont.list Jsont.string)
          sponsorable_logins;
      ]
    Scalar.int

(** The organization's Twitter username. *)
let twitter_username : (string option, t) Selection.t =
  Field.scalar "twitterUsername" "String" Field.named Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this organization. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Organization is adminable by the viewer. *)
let viewer_can_administer : (bool, t) Selection.t =
  Field.scalar "viewerCanAdminister" "Boolean" Field.(non_null named) Jsont.bool

(** Can the viewer pin repositories and gists to the profile? *)
let viewer_can_change_pinned_items : (bool, t) Selection.t =
  Field.scalar "viewerCanChangePinnedItems" "Boolean"
    Field.(non_null named)
    Jsont.bool

include (
  struct
    let viewer_can_create_projects : (bool, t) Selection.t =
      Field.scalar "viewerCanCreateProjects" "Boolean"
        Field.(non_null named)
        Jsont.bool
  end :
    sig
      val viewer_can_create_projects : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Can the current viewer create new projects on this owner. *)
    end)

(** Viewer can create repositories on this organization *)
let viewer_can_create_repositories : (bool, t) Selection.t =
  Field.scalar "viewerCanCreateRepositories" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Viewer can create teams on this organization. *)
let viewer_can_create_teams : (bool, t) Selection.t =
  Field.scalar "viewerCanCreateTeams" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether or not the viewer is able to sponsor this user/organization. *)
let viewer_can_sponsor : (bool, t) Selection.t =
  Field.scalar "viewerCanSponsor" "Boolean" Field.(non_null named) Jsont.bool

(** Viewer is an active member of this organization. *)
let viewer_is_a_member : (bool, t) Selection.t =
  Field.scalar "viewerIsAMember" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not this Organization is followed by the viewer. *)
let viewer_is_following : (bool, t) Selection.t =
  Field.scalar "viewerIsFollowing" "Boolean" Field.(non_null named) Jsont.bool

(** True if the viewer is sponsoring this user/organization. *)
let viewer_is_sponsoring : (bool, t) Selection.t =
  Field.scalar "viewerIsSponsoring" "Boolean" Field.(non_null named) Jsont.bool

(** Whether contributors are required to sign off on web-based commits for repositories in this organization. *)
let web_commit_signoff_required : (bool, t) Selection.t =
  Field.scalar "webCommitSignoffRequired" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The organization's public profile URL. *)
let website_url : (Types.uri option, t) Selection.t =
  Field.scalar "websiteUrl" "URI" Field.named Uri.jsont

(** [domains] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [is_verified]: Filter by if the domain is verified.}
 {- [is_approved]: Filter by if the domain is approved.}
 {- [order_by]: Ordering options for verifiable domains returned.}} *)
let domains_paged ?after ?first ?is_verified ?is_approved ?order_by
    (sel : ('a, Types.verifiable_domain) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      Connection.or_empty
        (domains ?after ?first ?is_verified ?is_approved ?order_by
           (Connection.page sel)))
    after

(** [enterprise_owners] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [query]: The search string to look for.}
 {- [organization_role]: The organization role to filter by.}
 {- [order_by]: Ordering options for enterprise owners returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let enterprise_owners_paged ?query ?organization_role ?order_by ?after ?first
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      enterprise_owners ?query ?organization_role ?order_by ?after ?first
        (Connection.page sel))
    after

(** [innersource_vulnerabilities] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for the returned vulnerabilities.}
 {- [ecosystem]: An ecosystem to filter vulnerabilities by.}
 {- [package]: A package name to filter vulnerabilities by.}
 {- [severities]: A list of severities to filter vulnerabilities by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let innersource_vulnerabilities_paged ?order_by ?ecosystem ?package ?severities
    ?after ?first (sel : ('a, Types.security_vulnerability) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      innersource_vulnerabilities ?order_by ?ecosystem ?package ?severities
        ?after ?first (Connection.page sel))
    after

(** [ip_allow_list_entries] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for IP allow list entries returned.}} *)
let ip_allow_list_entries_paged ?after ?first ?order_by
    (sel : ('a, Types.ip_allow_list_entry) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      ip_allow_list_entries ?after ?first ?order_by (Connection.page sel))
    after

(** [issue_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for issue fields returned from the connection.}} *)
let issue_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_fields) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      Connection.or_empty
        (issue_fields ?after ?first ?order_by (Connection.page sel)))
    after

(** [issue_types] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for issue types returned from the connection.}} *)
let issue_types_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_type) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      Connection.or_empty
        (issue_types ?after ?first ?order_by (Connection.page sel)))
    after

(** [lifetime_received_sponsorship_values] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for results returned from the connection.}} *)
let lifetime_received_sponsorship_values_paged ?after ?first ?order_by
    (sel : ('a, Types.sponsor_and_lifetime_value) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      lifetime_received_sponsorship_values ?after ?first ?order_by
        (Connection.page sel))
    after

(** [mannequins] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [login]: Filter mannequins by login.}
 {- [order_by]: Ordering options for mannequins returned from the connection.}} *)
let mannequins_paged ?after ?first ?login ?order_by
    (sel : ('a, Types.mannequin) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      mannequins ?after ?first ?login ?order_by (Connection.page sel))
    after

(** [member_statuses] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for user statuses returned from the connection.}} *)
let member_statuses_paged ?after ?first ?order_by
    (sel : ('a, Types.user_status) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after -> member_statuses ?after ?first ?order_by (Connection.page sel))
    after

(** [members_with_role] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let members_with_role_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after -> members_with_role ?after ?first (Connection.page sel))
    after

(** [packages] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [names]: Find packages by their names.}
 {- [repository_id]: Find packages in a repository by ID.}
 {- [package_type]: Filter registry package by type.}
 {- [order_by]: Ordering of the returned packages.}} *)
let packages_paged ?after ?first ?names ?repository_id ?package_type ?order_by
    (sel : ('a, Types.package) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      packages ?after ?first ?names ?repository_id ?package_type ?order_by
        (Connection.page sel))
    after

(** [pending_members] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pending_members_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after -> pending_members ?after ?first (Connection.page sel))
    after

(** [pinnable_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [types]: Filter the types of pinnable items that are returned.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pinnable_items_paged ?types ?after ?first
    (sel : ('a, Types.pinnable_item) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after -> pinnable_items ?types ?after ?first (Connection.page sel))
    after

(** [pinned_issue_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: The order in which to return pinned issue fields.}} *)
let pinned_issue_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_fields) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      Connection.or_empty
        (pinned_issue_fields ?after ?first ?order_by (Connection.page sel)))
    after

(** [pinned_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [types]: Filter the types of pinned items that are returned.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pinned_items_paged ?types ?after ?first
    (sel : ('a, Types.pinnable_item) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after -> pinned_items ?types ?after ?first (Connection.page sel))
    after

(** [planning_statuses] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let planning_statuses_paged ?after ?first
    (sel : ('a, Types.planning_status) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Organization"
    (fun after ->
      Connection.or_empty
        (planning_statuses ?after ?first (Connection.page sel)))
    after

(** [projects_v2] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [query]: A project to search for under the owner.}
 {- [order_by]: How to order the returned projects.}
 {- [min_permission_level]: Filter projects based on user role.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let projects_v2_paged ?query ?order_by ?min_permission_level ?after ?first
    (sel : ('a, Types.project_v2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      projects_v2 ?query ?order_by ?min_permission_level ?after ?first
        (Connection.page sel))
    after

(** [recent_projects] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let recent_projects_paged ?after ?first
    (sel : ('a, Types.project_v2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after -> recent_projects ?after ?first (Connection.page sel))
    after

(** [repositories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy. Internal repositories are considered private; consider using the visibility argument if only internal repositories are needed. Cannot be combined with the visibility argument.}
 {- [visibility]: If non-null, filters repositories according to visibility. Cannot be combined with the privacy argument.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [affiliations]: Array of viewer's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the current viewer owns.}
 {- [owner_affiliations]: Array of owner's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the organization or user being viewed owns.}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues_enabled]: If non-null, filters repositories according to whether they have issues enabled}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [is_archived]: If non-null, filters repositories according to whether they are archived and not maintained}
 {- [is_fork]: If non-null, filters repositories according to whether they are forks of another repository}} *)
let repositories_paged ?privacy ?visibility ?order_by ?affiliations
    ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?first
    ?is_archived ?is_fork (sel : ('a, Types.repository) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      repositories ?privacy ?visibility ?order_by ?affiliations
        ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?first
        ?is_archived ?is_fork (Connection.page sel))
    after

(** [repository_custom_properties] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let repository_custom_properties_paged ?after ?first
    (sel : ('a, Types.repository_custom_property) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      Connection.or_empty
        (repository_custom_properties ?after ?first (Connection.page sel)))
    after

(** [repository_discussion_comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [repository_id]: Filter discussion comments to only those in a specific repository.}
 {- [only_answers]: Filter discussion comments to only those that were marked as the answer}} *)
let repository_discussion_comments_paged ?after ?first ?repository_id
    ?only_answers (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      repository_discussion_comments ?after ?first ?repository_id ?only_answers
        (Connection.page sel))
    after

(** [repository_discussions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for discussions returned from the connection.}
 {- [repository_id]: Filter discussions to only those in a specific repository.}
 {- [answered]: Filter discussions to only those that have been answered or not. Defaults to including both answered and unanswered discussions.}
 {- [states]: A list of states to filter the discussions by.}} *)
let repository_discussions_paged ?after ?first ?order_by ?repository_id
    ?answered ?states (sel : ('a, Types.discussion) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      repository_discussions ?after ?first ?order_by ?repository_id ?answered
        ?states (Connection.page sel))
    after

(** [repository_migrations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [state]: Filter repository migrations by state.}
 {- [repository_name]: Filter repository migrations by repository name.}
 {- [order_by]: Ordering options for repository migrations returned.}} *)
let repository_migrations_paged ?after ?first ?state ?repository_name ?order_by
    (sel : ('a, Types.repository_migration) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      repository_migrations ?after ?first ?state ?repository_name ?order_by
        (Connection.page sel))
    after

(** [rulesets] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [include_parents]: Return rulesets configured at higher levels that apply to this organization}
 {- [targets]: Return rulesets that apply to the specified target}} *)
let rulesets_paged ?after ?first ?include_parents ?targets
    (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      Connection.or_empty
        (rulesets ?after ?first ?include_parents ?targets (Connection.page sel)))
    after

(** [sponsoring] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the users and organizations returned from the connection.}} *)
let sponsoring_paged ?after ?first ?order_by
    (sel : ('a, Types.sponsor) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after -> sponsoring ?after ?first ?order_by (Connection.page sel))
    after

(** [sponsors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [tier_id]: If given, will filter for sponsors at the given tier. Will only return sponsors whose tier the viewer is permitted to see.}
 {- [order_by]: Ordering options for sponsors returned from the connection.}} *)
let sponsors_paged ?after ?first ?tier_id ?order_by
    (sel : ('a, Types.sponsor) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      sponsors ?after ?first ?tier_id ?order_by (Connection.page sel))
    after

(** [sponsors_activities] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [period]: Filter activities returned to only those that occurred in the most recent specified time period. Set to ALL to avoid filtering by when the activity occurred. Will be ignored if [since] or [until] is given.}
 {- [since]: Filter activities to those that occurred on or after this time.}
 {- [until]: Filter activities to those that occurred before this time.}
 {- [order_by]: Ordering options for activity returned from the connection.}
 {- [actions]: Filter activities to only the specified actions.}
 {- [include_as_sponsor]: Whether to include those events where this sponsorable acted as the sponsor. Defaults to only including events where this sponsorable was the recipient of a sponsorship.}
 {- [include_private]: Whether or not to include private activities in the result set. Defaults to including public and private activities.}} *)
let sponsors_activities_paged ?after ?first ?period ?since ?until ?order_by
    ?actions ?include_as_sponsor ?include_private
    (sel : ('a, Types.sponsors_activity) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      sponsors_activities ?after ?first ?period ?since ?until ?order_by ?actions
        ?include_as_sponsor ?include_private (Connection.page sel))
    after

(** [sponsorship_newsletters] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for sponsorship updates returned from the connection.}} *)
let sponsorship_newsletters_paged ?after ?first ?order_by
    (sel : ('a, Types.sponsorship_newsletter) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      sponsorship_newsletters ?after ?first ?order_by (Connection.page sel))
    after

(** [sponsorships_as_maintainer] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [include_private]: Whether or not to include private sponsorships in the result set}
 {- [order_by]: Ordering options for sponsorships returned from this connection. If left blank, the sponsorships will be ordered based on relevancy to the viewer.}
 {- [active_only]: Whether to include only sponsorships that are active right now, versus all sponsorships this maintainer has ever received.}} *)
let sponsorships_as_maintainer_paged ?after ?first ?include_private ?order_by
    ?active_only (sel : ('a, Types.sponsorship) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      sponsorships_as_maintainer ?after ?first ?include_private ?order_by
        ?active_only (Connection.page sel))
    after

(** [sponsorships_as_sponsor] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for sponsorships returned from this connection. If left blank, the sponsorships will be ordered based on relevancy to the viewer.}
 {- [maintainer_logins]: Filter sponsorships returned to those for the specified maintainers. That is, the recipient of the sponsorship is a user or organization with one of the given logins.}
 {- [active_only]: Whether to include only sponsorships that are active right now, versus all sponsorships this sponsor has ever made.}} *)
let sponsorships_as_sponsor_paged ?after ?first ?order_by ?maintainer_logins
    ?active_only (sel : ('a, Types.sponsorship) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      sponsorships_as_sponsor ?after ?first ?order_by ?maintainer_logins
        ?active_only (Connection.page sel))
    after

(** [teams] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [privacy]: If non-null, filters teams according to privacy}
 {- [notification_setting]: If non-null, filters teams according to notification setting}
 {- [role]: If non-null, filters teams according to whether the viewer is an admin or member on team}
 {- [query]: If non-null, filters teams with query on team name and team slug}
 {- [user_logins]: User logins to filter by}
 {- [order_by]: Ordering options for teams returned from the connection}
 {- [ldap_mapped]: If true, filters teams that are mapped to an LDAP Group (Enterprise only)}
 {- [root_teams_only]: If true, restrict to only root teams}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let teams_paged ?privacy ?notification_setting ?role ?query ?user_logins
    ?order_by ?ldap_mapped ?root_teams_only ?after ?first
    (sel : ('a, Types.team) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Organization"
    (fun after ->
      teams ?privacy ?notification_setting ?role ?query ?user_logins ?order_by
        ?ldap_mapped ?root_teams_only ?after ?first (Connection.page sel))
    after
