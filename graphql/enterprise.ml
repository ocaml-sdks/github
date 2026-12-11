(** The object type [Enterprise].

An account to manage multiple organizations with consolidated policy and billing. *)

open Graphql_select

type t = Types.enterprise

(** The announcement banner set on this enterprise, if any. Only visible to members of the enterprise. *)
let announcement_banner (sel : ('a, Types.announcement_banner) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "announcementBanner" "AnnouncementBanner" Field.named sel

(** A URL pointing to the enterprise's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The enterprise's billing email. *)
let billing_email : (string option, t) Selection.t =
  Field.scalar "billingEmail" "String" Field.named Jsont.string

(** Enterprise billing information visible to enterprise billing managers. *)
let billing_info (sel : ('a, Types.enterprise_billing_info) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "billingInfo" "EnterpriseBillingInfo" Field.named sel

(** The configured Copilot code review policy. Requires enterprise AI controls read permissions. *)
let copilot_code_review_policy
    (sel : ('a, Types.enterprise_copilot_code_review_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "copilotCodeReviewPolicy" "EnterpriseCopilotCodeReviewPolicy"
    Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The description of the enterprise. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The description of the enterprise as HTML. *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHTML" "HTML" Field.(non_null named) Html.jsont

(** Find an enterprise team by its slug.

{ul
 {- [slug]: The slug of the enterprise team to find.}} *)
let enterprise_team ~slug (sel : ('a, Types.enterprise_team) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "enterpriseTeam" "EnterpriseTeam" Field.named
    ~args:[ Field.arg "slug" "String!" Jsont.string slug ]
    sel

(** A list of enterprise teams in this enterprise.

{ul
 {- [query]: The search string to look for.}
 {- [user_logins]: User logins to filter by. A maximum of 3 logins can be passed.}
 {- [order_by]: Ordering options for enterprise teams returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let enterprise_teams ?query ?user_logins ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.enterprise_team_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "enterpriseTeams" "EnterpriseTeamConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "userLogins" "[String!]" (Jsont.list Jsont.string) user_logins;
        Field.opt "orderBy" "EnterpriseTeamOrder" Input.jsont
          (order_by : Types.enterprise_team_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the Enterprise object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Innersource security vulnerabilities scoped to this enterprise.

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

(** The location of the enterprise. *)
let location : (string option, t) Selection.t =
  Field.scalar "location" "String" Field.named Jsont.string

(** A list of users who are members of this enterprise.

{ul
 {- [organization_logins]: Only return members within the organizations with these logins}
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for members returned from the connection.}
 {- [role]: The role of the user in the enterprise organization or server.}
 {- [deployment]: Only return members within the selected GitHub Enterprise deployment}
 {- [has_two_factor_enabled]: Only return members with this two-factor authentication status. Does not include members who only have an account on a GitHub Enterprise Server instance.

{b Upcoming Change on 2025-04-01 UTC} {b Description:} [hasTwoFactorEnabled] will be removed. Use [two_factor_method_security] instead. {b Reason:} [has_two_factor_enabled] will be removed.}
 {- [two_factor_method_security]: Only return members with this type of two-factor authentication method. Does not include members who only have an account on a GitHub Enterprise Server instance.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let members ?organization_logins ?query ?order_by ?role ?deployment
    ?has_two_factor_enabled ?two_factor_method_security ?after ?before ?first
    ?last (sel : ('a, Types.enterprise_member_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "members" "EnterpriseMemberConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "organizationLogins" "[String!]" (Jsont.list Jsont.string)
          organization_logins;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "EnterpriseMemberOrder" Input.jsont
          (order_by : Types.enterprise_member_order option);
        Field.opt "role" "EnterpriseUserAccountMembershipRole"
          Enterprise_user_account_membership_role.jsont role;
        Field.opt "deployment" "EnterpriseUserDeployment"
          Enterprise_user_deployment.jsont deployment;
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

(** The name of the enterprise. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** A list of organizations that belong to this enterprise.

{ul
 {- [query]: The search string to look for.}
 {- [viewer_organization_role]: The viewer's role in an organization.}
 {- [order_by]: Ordering options for organizations returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let organizations ?query ?viewer_organization_role ?order_by ?after ?before
    ?first ?last (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "organizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "viewerOrganizationRole" "RoleInOrganization"
          Role_in_organization.jsont viewer_organization_role;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Enterprise information visible to enterprise owners or enterprise owners' personal access tokens (classic) with read:enterprise or admin:enterprise scope. *)
let owner_info (sel : ('a, Types.enterprise_owner_info) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "ownerInfo" "EnterpriseOwnerInfo" Field.named sel

(** The raw content of the enterprise README. *)
let readme : (string option, t) Selection.t =
  Field.scalar "readme" "String" Field.named Jsont.string

(** The content of the enterprise README as HTML. *)
let readme_html : (Types.html, t) Selection.t =
  Field.scalar "readmeHTML" "HTML" Field.(non_null named) Html.jsont

(** A list of repository custom properties for this enterprise.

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

(** Returns a single repository custom property for the current enterprise by name.

{ul
 {- [property_name]: The name of the repository custom property to be returned.}} *)
let repository_custom_property ~property_name
    (sel : ('a, Types.repository_custom_property) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryCustomProperty" "RepositoryCustomProperty" Field.named
    ~args:[ Field.arg "propertyName" "String!" Jsont.string property_name ]
    sel

(** The HTTP path for this enterprise. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Returns a single ruleset from the current enterprise by ID.

{ul
 {- [database_id]: The ID of the ruleset to be returned.}} *)
let ruleset ~database_id (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "ruleset" "RepositoryRuleset" Field.named
    ~args:[ Field.arg "databaseId" "Int!" Scalar.int database_id ]
    sel

(** A list of rulesets for this enterprise.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let rulesets ?after ?before ?first ?last
    (sel : ('a, Types.repository_ruleset_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "rulesets" "RepositoryRulesetConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The enterprise's security contact email address. *)
let security_contact_email : (string option, t) Selection.t =
  Field.scalar "securityContactEmail" "String" Field.named Jsont.string

(** The URL-friendly identifier for the enterprise. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this enterprise. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** A list of repositories that belong to users. Only available for enterprises with Enterprise Managed Users.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for repositories returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let user_namespace_repositories ?query ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.user_namespace_repository_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "userNamespaceRepositories" "UserNamespaceRepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "RepositoryOrder" Input.jsont
          (order_by : Types.repository_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Is the current viewer an admin of this enterprise? *)
let viewer_is_admin : (bool, t) Selection.t =
  Field.scalar "viewerIsAdmin" "Boolean" Field.(non_null named) Jsont.bool

(** The URL of the enterprise website. *)
let website_url : (Types.uri option, t) Selection.t =
  Field.scalar "websiteUrl" "URI" Field.named Uri.jsont

(** [enterprise_teams] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: The search string to look for.}
 {- [user_logins]: User logins to filter by. A maximum of 3 logins can be passed.}
 {- [order_by]: Ordering options for enterprise teams returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let enterprise_teams_paged ?query ?user_logins ?order_by ?after ?first
    (sel : ('a, Types.enterprise_team) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Enterprise"
    (fun after ->
      enterprise_teams ?query ?user_logins ?order_by ?after ?first
        (Connection.page sel))
    after

(** [innersource_vulnerabilities] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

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
  Page.field ~typename:"Enterprise"
    (fun after ->
      innersource_vulnerabilities ?order_by ?ecosystem ?package ?severities
        ?after ?first (Connection.page sel))
    after

(** [members] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [organization_logins]: Only return members within the organizations with these logins}
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for members returned from the connection.}
 {- [role]: The role of the user in the enterprise organization or server.}
 {- [deployment]: Only return members within the selected GitHub Enterprise deployment}
 {- [has_two_factor_enabled]: Only return members with this two-factor authentication status. Does not include members who only have an account on a GitHub Enterprise Server instance.

{b Upcoming Change on 2025-04-01 UTC} {b Description:} [hasTwoFactorEnabled] will be removed. Use [two_factor_method_security] instead. {b Reason:} [has_two_factor_enabled] will be removed.}
 {- [two_factor_method_security]: Only return members with this type of two-factor authentication method. Does not include members who only have an account on a GitHub Enterprise Server instance.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let members_paged ?organization_logins ?query ?order_by ?role ?deployment
    ?has_two_factor_enabled ?two_factor_method_security ?after ?first
    (sel : ('a, Types.enterprise_member) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Enterprise"
    (fun after ->
      members ?organization_logins ?query ?order_by ?role ?deployment
        ?has_two_factor_enabled ?two_factor_method_security ?after ?first
        (Connection.page sel))
    after

(** [organizations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: The search string to look for.}
 {- [viewer_organization_role]: The viewer's role in an organization.}
 {- [order_by]: Ordering options for organizations returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let organizations_paged ?query ?viewer_organization_role ?order_by ?after ?first
    (sel : ('a, Types.organization) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Enterprise"
    (fun after ->
      organizations ?query ?viewer_organization_role ?order_by ?after ?first
        (Connection.page sel))
    after

(** [repository_custom_properties] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let repository_custom_properties_paged ?after ?first
    (sel : ('a, Types.repository_custom_property) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Enterprise"
    (fun after ->
      Connection.or_empty
        (repository_custom_properties ?after ?first (Connection.page sel)))
    after

(** [rulesets] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let rulesets_paged ?after ?first
    (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Enterprise"
    (fun after ->
      Connection.or_empty (rulesets ?after ?first (Connection.page sel)))
    after

(** [user_namespace_repositories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for repositories returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_namespace_repositories_paged ?query ?order_by ?after ?first
    (sel : ('a, Types.user_namespace_repository) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Enterprise"
    (fun after ->
      user_namespace_repositories ?query ?order_by ?after ?first
        (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Enterprise] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Enterprise" sel ids
