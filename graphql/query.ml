(** The root of queries, [Query].

The query root of GitHub's GraphQL interface. *)

open Graphql_select
include Graphql_select.Query

let entities ~representations (sel : ('a, Types.entity) Selection.t) :
    ('a option list, Types.query) Selection.t =
  Field.obj "_entities" "_Entity"
    Field.(non_null (list named))
    ~args:
      [
        Field.arg "representations" "[_Any!]!" (Jsont.list Jsont.json)
          representations;
      ]
    sel

(** Look up a code of conduct by its key

{ul
 {- [key]: The code of conduct's key}} *)
let code_of_conduct ~key (sel : ('a, Types.code_of_conduct) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "codeOfConduct" "CodeOfConduct" Field.named
    ~args:[ Field.arg "key" "String!" Jsont.string key ]
    sel

(** Look up a code of conduct by its key *)
let codes_of_conduct (sel : ('a, Types.code_of_conduct) Selection.t) :
    ('a option list option, Types.query) Selection.t =
  Field.obj "codesOfConduct" "CodeOfConduct" Field.(list named) sel

(** Look up an enterprise by URL slug.

{ul
 {- [slug]: The enterprise URL slug.}
 {- [invitation_token]: The enterprise invitation token.}} *)
let enterprise ~slug ?invitation_token
    (sel : ('a, Types.enterprise) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "enterprise" "Enterprise" Field.named
    ~args:
      [
        Field.arg "slug" "String!" Jsont.string slug;
        Field.opt "invitationToken" "String" Jsont.string invitation_token;
      ]
    sel

(** Look up a pending enterprise administrator invitation by invitee, enterprise and role.

{ul
 {- [user_login]: The login of the user invited to join the enterprise.}
 {- [enterprise_slug]: The slug of the enterprise the user was invited to join.}
 {- [role]: The role for the enterprise member invitation.}} *)
let enterprise_administrator_invitation ~user_login ~enterprise_slug ~role
    (sel : ('a, Types.enterprise_administrator_invitation) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "enterpriseAdministratorInvitation"
    "EnterpriseAdministratorInvitation" Field.named
    ~args:
      [
        Field.arg "userLogin" "String!" Jsont.string user_login;
        Field.arg "enterpriseSlug" "String!" Jsont.string enterprise_slug;
        Field.arg "role" "EnterpriseAdministratorRole!"
          Enterprise_administrator_role.jsont role;
      ]
    sel

(** Look up a pending enterprise administrator invitation by invitation token. If the invitation was sent to an email address, the viewer must have verified that email address, or otherwise be an administrator of the enterprise.

{ul
 {- [invitation_token]: The invitation token sent with the invitation email.}} *)
let enterprise_administrator_invitation_by_token ~invitation_token
    (sel : ('a, Types.enterprise_administrator_invitation) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "enterpriseAdministratorInvitationByToken"
    "EnterpriseAdministratorInvitation" Field.named
    ~args:
      [ Field.arg "invitationToken" "String!" Jsont.string invitation_token ]
    sel

(** Look up a pending enterprise unaffiliated member invitation by invitee and enterprise.

{ul
 {- [user_login]: The login of the user invited to join the enterprise.}
 {- [enterprise_slug]: The slug of the enterprise the user was invited to join.}} *)
let enterprise_member_invitation ~user_login ~enterprise_slug
    (sel : ('a, Types.enterprise_member_invitation) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "enterpriseMemberInvitation" "EnterpriseMemberInvitation"
    Field.named
    ~args:
      [
        Field.arg "userLogin" "String!" Jsont.string user_login;
        Field.arg "enterpriseSlug" "String!" Jsont.string enterprise_slug;
      ]
    sel

(** Look up a pending enterprise unaffiliated member invitation by invitation token. If the invitation was sent to an email address, the viewer must have verified that email address, or otherwise be an administrator of the enterprise.

{ul
 {- [invitation_token]: The invitation token sent with the invitation email.}} *)
let enterprise_member_invitation_by_token ~invitation_token
    (sel : ('a, Types.enterprise_member_invitation) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "enterpriseMemberInvitationByToken" "EnterpriseMemberInvitation"
    Field.named
    ~args:
      [ Field.arg "invitationToken" "String!" Jsont.string invitation_token ]
    sel

(** ID of the object. *)
let id : (Types.query Id.t, Types.query) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Look up an open source license by its key

{ul
 {- [key]: The license's downcased SPDX ID}} *)
let license ~key (sel : ('a, Types.license) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "license" "License" Field.named
    ~args:[ Field.arg "key" "String!" Jsont.string key ]
    sel

(** Return a list of known open source licenses *)
let licenses (sel : ('a, Types.license) Selection.t) :
    ('a option list, Types.query) Selection.t =
  Field.obj "licenses" "License" Field.(non_null (list named)) sel

(** Get alphabetically sorted list of Marketplace categories

{ul
 {- [include_categories]: Return only the specified categories.}
 {- [exclude_empty]: Exclude categories with no listings.}
 {- [exclude_subcategories]: Returns top level categories only, excluding any subcategories.}} *)
let marketplace_categories ?include_categories ?exclude_empty
    ?exclude_subcategories (sel : ('a, Types.marketplace_category) Selection.t)
    : ('a list, Types.query) Selection.t =
  Field.obj "marketplaceCategories" "MarketplaceCategory"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "includeCategories" "[String!]" (Jsont.list Jsont.string)
          include_categories;
        Field.opt "excludeEmpty" "Boolean" Jsont.bool exclude_empty;
        Field.opt "excludeSubcategories" "Boolean" Jsont.bool
          exclude_subcategories;
      ]
    sel

(** Look up a Marketplace category by its slug.

{ul
 {- [slug]: The URL slug of the category.}
 {- [use_topic_aliases]: Also check topic aliases for the category slug}} *)
let marketplace_category ~slug ?use_topic_aliases
    (sel : ('a, Types.marketplace_category) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "marketplaceCategory" "MarketplaceCategory" Field.named
    ~args:
      [
        Field.arg "slug" "String!" Jsont.string slug;
        Field.opt "useTopicAliases" "Boolean" Jsont.bool use_topic_aliases;
      ]
    sel

(** Look up a single Marketplace listing

{ul
 {- [slug]: Select the listing that matches this slug. It's the short name of the listing used in its URL.}} *)
let marketplace_listing ~slug
    (sel : ('a, Types.marketplace_listing) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "marketplaceListing" "MarketplaceListing" Field.named
    ~args:[ Field.arg "slug" "String!" Jsont.string slug ]
    sel

(** Look up Marketplace listings

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [category_slug]: Select only listings with the given category.}
 {- [use_topic_aliases]: Also check topic aliases for the category slug}
 {- [viewer_can_admin]: Select listings to which user has admin access. If omitted, listings visible to the viewer are returned.}
 {- [admin_id]: Select listings that can be administered by the specified user.}
 {- [organization_id]: Select listings for products owned by the specified organization.}
 {- [all_states]: Select listings visible to the viewer even if they are not approved. If omitted or false, only approved listings will be returned.}
 {- [slugs]: Select the listings with these slugs, if they are visible to the viewer.}
 {- [primary_category_only]: Select only listings where the primary category matches the given category slug.}
 {- [with_free_trials_only]: Select only listings that offer a free trial.}} *)
let marketplace_listings ?after ?before ?first ?last ?category_slug
    ?use_topic_aliases ?viewer_can_admin ?admin_id ?organization_id ?all_states
    ?slugs ?primary_category_only ?with_free_trials_only
    (sel : ('a, Types.marketplace_listing_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "marketplaceListings" "MarketplaceListingConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "categorySlug" "String" Jsont.string category_slug;
        Field.opt "useTopicAliases" "Boolean" Jsont.bool use_topic_aliases;
        Field.opt "viewerCanAdmin" "Boolean" Jsont.bool viewer_can_admin;
        Field.opt "adminId" "ID" Id.jsont admin_id;
        Field.opt "organizationId" "ID" Id.jsont organization_id;
        Field.opt "allStates" "Boolean" Jsont.bool all_states;
        Field.opt "slugs" "[String]" (Jsont.list Jsont.string) slugs;
        Field.opt "primaryCategoryOnly" "Boolean" Jsont.bool
          primary_category_only;
        Field.opt "withFreeTrialsOnly" "Boolean" Jsont.bool
          with_free_trials_only;
      ]
    sel

(** Return information about the GitHub instance *)
let meta (sel : ('a, Types.git_hub_metadata) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "meta" "GitHubMetadata" Field.(non_null named) sel

(** Fetches an object given its ID.

{ul
 {- [id]: ID of the object.}} *)
let node ~id (sel : ('a, Types.node) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "node" "Node" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Lookup nodes by a list of IDs.

{ul
 {- [ids]: The list of node IDs.}} *)
let nodes ~ids (sel : ('a, Types.node) Selection.t) :
    ('a option list, Types.query) Selection.t =
  Field.obj "nodes" "Node"
    Field.(non_null (list named))
    ~args:[ Field.arg "ids" "[ID!]!" (Jsont.list Id.jsont) ids ]
    sel

(** Lookup a organization by login.

{ul
 {- [login]: The organization's login.}} *)
let organization ~login (sel : ('a, Types.organization) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "organization" "Organization" Field.named
    ~args:[ Field.arg "login" "String!" Jsont.string login ]
    sel

(** The client's rate limit information.

{ul
 {- [dry_run]: If true, calculate the cost for the query without evaluating it}} *)
let rate_limit ?dry_run (sel : ('a, Types.rate_limit) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "rateLimit" "RateLimit" Field.named
    ~args:[ Field.opt "dryRun" "Boolean" Jsont.bool dry_run ]
    sel

(** Workaround for re-exposing the root query object. (Refer to https://github.com/facebook/relay/issues/112 for more information.) *)
let relay (sel : ('a, Types.query) Selection.t) : ('a, Types.query) Selection.t
    =
  Field.obj "relay" "Query" Field.(non_null named) sel

(** Lookup a given repository by the owner and repository name.

{ul
 {- [owner]: The login field of a user or organization}
 {- [name]: The name of the repository}
 {- [follow_renames]: Follow repository renames. If disabled, a repository referenced by its old name will return an error.}} *)
let repository ~owner ~name ?follow_renames
    (sel : ('a, Types.repository) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "repository" "Repository" Field.named
    ~args:
      [
        Field.arg "owner" "String!" Jsont.string owner;
        Field.arg "name" "String!" Jsont.string name;
        Field.opt "followRenames" "Boolean" Jsont.bool follow_renames;
      ]
    sel

(** Lookup a repository owner (ie. either a User or an Organization) by login.

{ul
 {- [login]: The username to lookup the owner by.}} *)
let repository_owner ~login (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "repositoryOwner" "RepositoryOwner" Field.named
    ~args:[ Field.arg "login" "String!" Jsont.string login ]
    sel

(** Lookup resource by a URL.

{ul
 {- [url]: The URL.}} *)
let resource ~url (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "resource" "UniformResourceLocatable" Field.named
    ~args:[ Field.arg "url" "URI!" Uri.jsont url ]
    sel

(** Perform a search across resources, returning a maximum of 1,000 results.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: The search string to look for. GitHub search syntax is supported. For more information, see "{{:https://docs.github.com/search-github/searching-on-github} Searching on GitHub}," "{{:https://docs.github.com/search-github/getting-started-with-searching-on-github/understanding-the-search-syntax} Understanding the search syntax}," and "{{:https://docs.github.com/search-github/getting-started-with-searching-on-github/sorting-search-results} Sorting search results}."}
 {- [type_]: The types of search items to search within.}} *)
let search ?after ?before ?first ?last ~query ~type_
    (sel : ('a, Types.search_result_item_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "search" "SearchResultItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "query" "String!" Jsont.string query;
        Field.arg "type" "SearchType!" Search_type.jsont type_;
      ]
    sel

(** GitHub Security Advisories

{ul
 {- [order_by]: Ordering options for the returned topics.}
 {- [identifier]: Filter advisories by identifier, e.g. GHSA or CVE.}
 {- [published_since]: Filter advisories to those published since a time in the past.}
 {- [updated_since]: Filter advisories to those updated since a time in the past.}
 {- [classifications]: A list of classifications to filter advisories by.}
 {- [epss_percentage]: The EPSS percentage to filter advisories by.}
 {- [epss_percentile]: The EPSS percentile to filter advisories by.}
 {- [severities]: A list of advisory severities to filter advisories by.}
 {- [is_withdrawn]: Filter advisories by withdrawn status. True returns only withdrawn advisories. False excludes withdrawn advisories.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let security_advisories ?order_by ?identifier ?published_since ?updated_since
    ?classifications ?epss_percentage ?epss_percentile ?severities ?is_withdrawn
    ?after ?before ?first ?last
    (sel : ('a, Types.security_advisory_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "securityAdvisories" "SecurityAdvisoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "SecurityAdvisoryOrder" Input.jsont
          (order_by : Types.security_advisory_order option);
        Field.opt "identifier" "SecurityAdvisoryIdentifierFilter" Input.jsont
          (identifier : Types.security_advisory_identifier_filter option);
        Field.opt "publishedSince" "DateTime" Scalar.date_time published_since;
        Field.opt "updatedSince" "DateTime" Scalar.date_time updated_since;
        Field.opt "classifications" "[SecurityAdvisoryClassification!]"
          (Jsont.list Security_advisory_classification.jsont)
          classifications;
        Field.opt "epssPercentage" "Float" Jsont.number epss_percentage;
        Field.opt "epssPercentile" "Float" Jsont.number epss_percentile;
        Field.opt "severities" "[SecurityAdvisorySeverity!]"
          (Jsont.list Security_advisory_severity.jsont)
          severities;
        Field.opt "isWithdrawn" "Boolean" Jsont.bool is_withdrawn;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Fetch a Security Advisory by its GHSA ID

{ul
 {- [ghsa_id]: GitHub Security Advisory ID.}} *)
let security_advisory ~ghsa_id (sel : ('a, Types.security_advisory) Selection.t)
    : ('a option, Types.query) Selection.t =
  Field.obj "securityAdvisory" "SecurityAdvisory" Field.named
    ~args:[ Field.arg "ghsaId" "String!" Jsont.string ghsa_id ]
    sel

(** Software Vulnerabilities documented by GitHub Security Advisories

{ul
 {- [order_by]: Ordering options for the returned topics.}
 {- [ecosystem]: An ecosystem to filter vulnerabilities by.}
 {- [package]: A package name to filter vulnerabilities by.}
 {- [severities]: A list of severities to filter vulnerabilities by.}
 {- [classifications]: A list of advisory classifications to filter vulnerabilities by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let security_vulnerabilities ?order_by ?ecosystem ?package ?severities
    ?classifications ?after ?before ?first ?last
    (sel : ('a, Types.security_vulnerability_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "securityVulnerabilities" "SecurityVulnerabilityConnection"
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
        Field.opt "classifications" "[SecurityAdvisoryClassification!]"
          (Jsont.list Security_advisory_classification.jsont)
          classifications;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Users and organizations who can be sponsored via GitHub Sponsors.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for users and organizations returned from the connection.}
 {- [only_dependencies]: Whether only sponsorables who own the viewer's dependencies will be returned. Must be authenticated to use. Can check an organization instead for their dependencies owned by sponsorables by passing orgLoginForDependencies.}
 {- [org_login_for_dependencies]: Optional organization username for whose dependencies should be checked. Used when onlyDependencies = true. Omit to check your own dependencies. If you are not an administrator of the organization, only dependencies from its public repositories will be considered.}
 {- [dependency_ecosystem]: Optional filter for which dependencies should be checked for sponsorable owners. Only sponsorable owners of dependencies in this ecosystem will be included. Used when onlyDependencies = true.

{b Upcoming Change on 2022-07-01 UTC} {b Description:} [dependencyEcosystem] will be removed. Use the ecosystem argument instead. {b Reason:} The type is switching from SecurityAdvisoryEcosystem to DependencyGraphEcosystem.}
 {- [ecosystem]: Optional filter for which dependencies should be checked for sponsorable owners. Only sponsorable owners of dependencies in this ecosystem will be included. Used when onlyDependencies = true.}} *)
let sponsorables ?after ?before ?first ?last ?order_by ?only_dependencies
    ?org_login_for_dependencies ?dependency_ecosystem ?ecosystem
    (sel : ('a, Types.sponsorable_item_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "sponsorables" "SponsorableItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "SponsorableOrder" Input.jsont
          (order_by : Types.sponsorable_order option);
        Field.opt "onlyDependencies" "Boolean" Jsont.bool only_dependencies;
        Field.opt "orgLoginForDependencies" "String" Jsont.string
          org_login_for_dependencies;
        Field.opt "dependencyEcosystem" "SecurityAdvisoryEcosystem"
          Security_advisory_ecosystem.jsont dependency_ecosystem;
        Field.opt "ecosystem" "DependencyGraphEcosystem"
          Dependency_graph_ecosystem.jsont ecosystem;
      ]
    sel

(** Look up a topic by name.

{ul
 {- [name]: The topic's name.}} *)
let topic ~name (sel : ('a, Types.topic) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "topic" "Topic" Field.named
    ~args:[ Field.arg "name" "String!" Jsont.string name ]
    sel

(** Lookup a user by login.

{ul
 {- [login]: The user's login.}} *)
let user ~login (sel : ('a, Types.user) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "user" "User" Field.named
    ~args:[ Field.arg "login" "String!" Jsont.string login ]
    sel

(** The currently authenticated user. *)
let viewer (sel : ('a, Types.user) Selection.t) : ('a, Types.query) Selection.t
    =
  Field.obj "viewer" "User" Field.(non_null named) sel

(** [marketplace_listings] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [category_slug]: Select only listings with the given category.}
 {- [use_topic_aliases]: Also check topic aliases for the category slug}
 {- [viewer_can_admin]: Select listings to which user has admin access. If omitted, listings visible to the viewer are returned.}
 {- [admin_id]: Select listings that can be administered by the specified user.}
 {- [organization_id]: Select listings for products owned by the specified organization.}
 {- [all_states]: Select listings visible to the viewer even if they are not approved. If omitted or false, only approved listings will be returned.}
 {- [slugs]: Select the listings with these slugs, if they are visible to the viewer.}
 {- [primary_category_only]: Select only listings where the primary category matches the given category slug.}
 {- [with_free_trials_only]: Select only listings that offer a free trial.}} *)
let marketplace_listings_paged ?after ?first ?category_slug ?use_topic_aliases
    ?viewer_can_admin ?admin_id ?organization_id ?all_states ?slugs
    ?primary_category_only ?with_free_trials_only
    (sel : ('a, Types.marketplace_listing) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      marketplace_listings ?after ?first ?category_slug ?use_topic_aliases
        ?viewer_can_admin ?admin_id ?organization_id ?all_states ?slugs
        ?primary_category_only ?with_free_trials_only (Connection.page sel))
    after

(** [search] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [query]: The search string to look for. GitHub search syntax is supported. For more information, see "{{:https://docs.github.com/search-github/searching-on-github} Searching on GitHub}," "{{:https://docs.github.com/search-github/getting-started-with-searching-on-github/understanding-the-search-syntax} Understanding the search syntax}," and "{{:https://docs.github.com/search-github/getting-started-with-searching-on-github/sorting-search-results} Sorting search results}."}
 {- [type_]: The types of search items to search within.}} *)
let search_paged ?after ?first ~query ~type_
    (sel : ('a, Types.search_result_item) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after -> search ?after ?first ~query ~type_ (Connection.page sel))
    after

(** [security_advisories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for the returned topics.}
 {- [identifier]: Filter advisories by identifier, e.g. GHSA or CVE.}
 {- [published_since]: Filter advisories to those published since a time in the past.}
 {- [updated_since]: Filter advisories to those updated since a time in the past.}
 {- [classifications]: A list of classifications to filter advisories by.}
 {- [epss_percentage]: The EPSS percentage to filter advisories by.}
 {- [epss_percentile]: The EPSS percentile to filter advisories by.}
 {- [severities]: A list of advisory severities to filter advisories by.}
 {- [is_withdrawn]: Filter advisories by withdrawn status. True returns only withdrawn advisories. False excludes withdrawn advisories.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let security_advisories_paged ?order_by ?identifier ?published_since
    ?updated_since ?classifications ?epss_percentage ?epss_percentile
    ?severities ?is_withdrawn ?after ?first
    (sel : ('a, Types.security_advisory) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      security_advisories ?order_by ?identifier ?published_since ?updated_since
        ?classifications ?epss_percentage ?epss_percentile ?severities
        ?is_withdrawn ?after ?first (Connection.page sel))
    after

(** [security_vulnerabilities] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for the returned topics.}
 {- [ecosystem]: An ecosystem to filter vulnerabilities by.}
 {- [package]: A package name to filter vulnerabilities by.}
 {- [severities]: A list of severities to filter vulnerabilities by.}
 {- [classifications]: A list of advisory classifications to filter vulnerabilities by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let security_vulnerabilities_paged ?order_by ?ecosystem ?package ?severities
    ?classifications ?after ?first
    (sel : ('a, Types.security_vulnerability) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      security_vulnerabilities ?order_by ?ecosystem ?package ?severities
        ?classifications ?after ?first (Connection.page sel))
    after

(** [sponsorables] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for users and organizations returned from the connection.}
 {- [only_dependencies]: Whether only sponsorables who own the viewer's dependencies will be returned. Must be authenticated to use. Can check an organization instead for their dependencies owned by sponsorables by passing orgLoginForDependencies.}
 {- [org_login_for_dependencies]: Optional organization username for whose dependencies should be checked. Used when onlyDependencies = true. Omit to check your own dependencies. If you are not an administrator of the organization, only dependencies from its public repositories will be considered.}
 {- [dependency_ecosystem]: Optional filter for which dependencies should be checked for sponsorable owners. Only sponsorable owners of dependencies in this ecosystem will be included. Used when onlyDependencies = true.

{b Upcoming Change on 2022-07-01 UTC} {b Description:} [dependencyEcosystem] will be removed. Use the ecosystem argument instead. {b Reason:} The type is switching from SecurityAdvisoryEcosystem to DependencyGraphEcosystem.}
 {- [ecosystem]: Optional filter for which dependencies should be checked for sponsorable owners. Only sponsorable owners of dependencies in this ecosystem will be included. Used when onlyDependencies = true.}} *)
let sponsorables_paged ?after ?first ?order_by ?only_dependencies
    ?org_login_for_dependencies ?dependency_ecosystem ?ecosystem
    (sel : ('a, Types.sponsorable_item) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      sponsorables ?after ?first ?order_by ?only_dependencies
        ?org_login_for_dependencies ?dependency_ecosystem ?ecosystem
        (Connection.page sel))
    after
