(** The object type [User].

A user is an individual's account on GitHub that owns repositories and can make new content. *)

open Graphql_select

type t = Types.user

(** Determine if this repository owner has any items that can be pinned to their profile.

{ul
 {- [type_]: Filter to only a particular kind of pinnable item.}} *)
let any_pinnable_items ?type_ () : (bool, t) Selection.t =
  Field.scalar "anyPinnableItems" "Boolean"
    Field.(non_null named)
    ~args:[ Field.opt "type" "PinnableItemType" Pinnable_item_type.jsont type_ ]
    Jsont.bool

(** A URL pointing to the user's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The user's public profile bio. *)
let bio : (string option, t) Selection.t =
  Field.scalar "bio" "String" Field.named Jsont.string

(** The user's public profile bio as HTML. *)
let bio_html : (Types.html, t) Selection.t =
  Field.scalar "bioHTML" "HTML" Field.(non_null named) Html.jsont

(** Could this user receive email notifications, if the organization had notification restrictions enabled?

{ul
 {- [login]: The login of the organization to check.}} *)
let can_receive_organization_emails_when_notifications_restricted ~login :
    (bool, t) Selection.t =
  Field.scalar "canReceiveOrganizationEmailsWhenNotificationsRestricted"
    "Boolean"
    Field.(non_null named)
    ~args:[ Field.arg "login" "String!" Jsont.string login ]
    Jsont.bool

(** A list of commit comments made by this user.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let commit_comments ?after ?before ?first ?last
    (sel : ('a, Types.commit_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "commitComments" "CommitCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The user's public profile company. *)
let company : (string option, t) Selection.t =
  Field.scalar "company" "String" Field.named Jsont.string

(** The user's public profile company as HTML. *)
let company_html : (Types.html, t) Selection.t =
  Field.scalar "companyHTML" "HTML" Field.(non_null named) Html.jsont

(** The collection of contributions this user has made to different repositories.

{ul
 {- [organization_id]: The ID of the organization used to filter contributions.}
 {- [from]: Only contributions made at this time or later will be counted. If omitted, defaults to a year ago.}
 {- [to_]: Only contributions made before and up to (including) this time will be counted. If omitted, defaults to the current time or one year from the provided from argument.}} *)
let contributions_collection ?organization_id ?from ?to_
    (sel : ('a, Types.contributions_collection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "contributionsCollection" "ContributionsCollection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "organizationID" "ID" Id.jsont organization_id;
        Field.opt "from" "DateTime" Scalar.date_time from;
        Field.opt "to" "DateTime" Scalar.date_time to_;
      ]
    sel

(** The user's Copilot endpoint information *)
let copilot_endpoints (sel : ('a, Types.copilot_endpoints) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "copilotEndpoints" "CopilotEndpoints" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The user's publicly visible profile email. *)
let email : (string, t) Selection.t =
  Field.scalar "email" "String" Field.(non_null named) Jsont.string

(** A list of enterprises that the user belongs to.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the User's enterprises.}
 {- [membership_type]: Filter enterprises returned based on the user's membership type.}} *)
let enterprises ?after ?before ?first ?last ?order_by ?membership_type
    (sel : ('a, Types.enterprise_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "enterprises" "EnterpriseConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "EnterpriseOrder" Input.jsont
          (order_by : Types.enterprise_order option);
        Field.opt "membershipType" "EnterpriseMembershipType"
          Enterprise_membership_type.jsont membership_type;
      ]
    sel

(** The estimated next GitHub Sponsors payout for this user/organization in cents (USD). *)
let estimated_next_sponsors_payout_in_cents : (int64, t) Selection.t =
  Field.scalar "estimatedNextSponsorsPayoutInCents" "Int"
    Field.(non_null named)
    Scalar.int

(** A list of users the given user is followed by.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let followers ?after ?before ?first ?last
    (sel : ('a, Types.follower_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "followers" "FollowerConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of users the given user is following.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let following ?after ?before ?first ?last
    (sel : ('a, Types.following_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "following" "FollowingConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Find gist by repo name.

{ul
 {- [name]: The gist name to find.}} *)
let gist ~name (sel : ('a, Types.gist) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "gist" "Gist" Field.named
    ~args:[ Field.arg "name" "String!" Jsont.string name ]
    sel

(** A list of gist comments made by this user.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let gist_comments ?after ?before ?first ?last
    (sel : ('a, Types.gist_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "gistComments" "GistCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of the Gists the user has created.

{ul
 {- [privacy]: Filters Gists according to privacy.}
 {- [order_by]: Ordering options for gists returned from the connection}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let gists ?privacy ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.gist_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "gists" "GistConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "privacy" "GistPrivacy" Gist_privacy.jsont privacy;
        Field.opt "orderBy" "GistOrder" Input.jsont
          (order_by : Types.gist_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** True if this user/organization has a GitHub Sponsors listing. *)
let has_sponsors_listing : (bool, t) Selection.t =
  Field.scalar "hasSponsorsListing" "Boolean" Field.(non_null named) Jsont.bool

(** The hovercard information for this user in a given context

{ul
 {- [primary_subject_id]: The ID of the subject to get the hovercard in the context of}} *)
let hovercard ?primary_subject_id (sel : ('a, Types.hovercard) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "hovercard" "Hovercard"
    Field.(non_null named)
    ~args:[ Field.opt "primarySubjectId" "ID" Id.jsont primary_subject_id ]
    sel

(** The Node ID of the User object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The interaction ability settings for this user. *)
let interaction_ability
    (sel : ('a, Types.repository_interaction_ability) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "interactionAbility" "RepositoryInteractionAbility" Field.named sel

(** Whether or not this user is a participant in the GitHub Security Bug Bounty. *)
let is_bounty_hunter : (bool, t) Selection.t =
  Field.scalar "isBountyHunter" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not this user is a participant in the GitHub Campus Experts Program. *)
let is_campus_expert : (bool, t) Selection.t =
  Field.scalar "isCampusExpert" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not this user is a GitHub Developer Program member. *)
let is_developer_program_member : (bool, t) Selection.t =
  Field.scalar "isDeveloperProgramMember" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether or not this user is a GitHub employee. *)
let is_employee : (bool, t) Selection.t =
  Field.scalar "isEmployee" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not this user is following the viewer. Inverse of viewerIsFollowing *)
let is_following_viewer : (bool, t) Selection.t =
  Field.scalar "isFollowingViewer" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not this user is a member of the GitHub Stars Program. *)
let is_git_hub_star : (bool, t) Selection.t =
  Field.scalar "isGitHubStar" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the user has marked themselves as for hire. *)
let is_hireable : (bool, t) Selection.t =
  Field.scalar "isHireable" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not this user is a site administrator. *)
let is_site_admin : (bool, t) Selection.t =
  Field.scalar "isSiteAdmin" "Boolean" Field.(non_null named) Jsont.bool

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

(** Whether or not this user is the viewing user. *)
let is_viewer : (bool, t) Selection.t =
  Field.scalar "isViewer" "Boolean" Field.(non_null named) Jsont.bool

(** A list of issue comments made by this user.

{ul
 {- [order_by]: Ordering options for issue comments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let issue_comments ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "issueComments" "IssueCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueCommentOrder" Input.jsont
          (order_by : Types.issue_comment_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of the user's issue fields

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

(** A list of the user's issue types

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

(** A list of issues associated with this user.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let issues ?order_by ?labels ?states ?filter_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "issues" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueOrder" Input.jsont
          (order_by : Types.issue_order option);
        Field.opt "labels" "[String!]" (Jsont.list Jsont.string) labels;
        Field.opt "states" "[IssueState!]" (Jsont.list Issue_state.jsont) states;
        Field.opt "filterBy" "IssueFilters" Input.jsont
          (filter_by : Types.issue_filters option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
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

(** A user-curated list of repositories

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let lists ?after ?before ?first ?last
    (sel : ('a, Types.user_list_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "lists" "UserListConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The user's public profile location. *)
let location : (string option, t) Selection.t =
  Field.scalar "location" "String" Field.named Jsont.string

(** The username used to login. *)
let login : (string, t) Selection.t =
  Field.scalar "login" "String" Field.(non_null named) Jsont.string

(** The estimated monthly GitHub Sponsors income for this user/organization in cents (USD). *)
let monthly_estimated_sponsors_income_in_cents : (int64, t) Selection.t =
  Field.scalar "monthlyEstimatedSponsorsIncomeInCents" "Int"
    Field.(non_null named)
    Scalar.int

(** The user's public profile name. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** Find an organization by its login that the user belongs to.

{ul
 {- [login]: The login of the organization to find.}} *)
let organization ~login (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "organization" "Organization" Field.named
    ~args:[ Field.arg "login" "String!" Jsont.string login ]
    sel

(** Verified email addresses that match verified domains for a specified organization the user is a member of.

{ul
 {- [login]: The login of the organization to match verified domains from.}} *)
let organization_verified_domain_emails ~login : (string list, t) Selection.t =
  Field.scalar "organizationVerifiedDomainEmails" "String"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.arg "login" "String!" Jsont.string login ]
    Jsont.string

(** A list of organizations the user belongs to.

{ul
 {- [order_by]: Ordering options for the User's organizations.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let organizations ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "organizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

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

(** The planning statuses issues in the user's repositories can be in, or null when issue statuses aren't available. Planning statuses are returned in display order. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet.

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

(** The HTTP path listing user's projects *)
let projects_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "projectsResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL listing user's projects *)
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

(** The user's profile pronouns *)
let pronouns : (string option, t) Selection.t =
  Field.scalar "pronouns" "String" Field.named Jsont.string

(** A list of public keys associated with this user.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let public_keys ?after ?before ?first ?last
    (sel : ('a, Types.public_key_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "publicKeys" "PublicKeyConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of pull requests associated with this user.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pull_requests ?states ?labels ?head_ref_name ?base_ref_name ?order_by ?after
    ?before ?first ?last (sel : ('a, Types.pull_request_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "pullRequests" "PullRequestConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "states" "[PullRequestState!]"
          (Jsont.list Pull_request_state.jsont)
          states;
        Field.opt "labels" "[String!]" (Jsont.list Jsont.string) labels;
        Field.opt "headRefName" "String" Jsont.string head_ref_name;
        Field.opt "baseRefName" "String" Jsont.string base_ref_name;
        Field.opt "orderBy" "IssueOrder" Input.jsont
          (order_by : Types.issue_order option);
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

(** A list of repositories that the user recently contributed to.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues]: If non-null, filters repositories according to whether they have issues enabled}
 {- [include_user_repositories]: If true, include user repositories}
 {- [contribution_types]: If non-null, include only the specified types of contributions. The GitHub.com UI uses \[COMMIT, ISSUE, PULL_REQUEST, REPOSITORY\]}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let repositories_contributed_to ?privacy ?order_by ?is_locked ?has_issues
    ?include_user_repositories ?contribution_types ?after ?before ?first ?last
    (sel : ('a, Types.repository_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repositoriesContributedTo" "RepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "privacy" "RepositoryPrivacy" Repository_privacy.jsont privacy;
        Field.opt "orderBy" "RepositoryOrder" Input.jsont
          (order_by : Types.repository_order option);
        Field.opt "isLocked" "Boolean" Jsont.bool is_locked;
        Field.opt "hasIssues" "Boolean" Jsont.bool has_issues;
        Field.opt "includeUserRepositories" "Boolean" Jsont.bool
          include_user_repositories;
        Field.opt "contributionTypes" "[RepositoryContributionType]"
          (Jsont.list Repository_contribution_type.jsont)
          contribution_types;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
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

(** The HTTP path for this user *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Replies this user has saved

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: The field to order saved replies by.}} *)
let saved_replies ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.saved_reply_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "savedReplies" "SavedReplyConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "SavedReplyOrder" Input.jsont
          (order_by : Types.saved_reply_order option);
      ]
    sel

(** The user's social media accounts, ordered as they appear on the user's profile.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let social_accounts ?after ?before ?first ?last
    (sel : ('a, Types.social_account_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "socialAccounts" "SocialAccountConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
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

(** Repositories the user has starred.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [owned_by_viewer]: Filters starred repositories to only return repositories owned by the viewer.}
 {- [order_by]: Order for connection}} *)
let starred_repositories ?after ?before ?first ?last ?owned_by_viewer ?order_by
    (sel : ('a, Types.starred_repository_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "starredRepositories" "StarredRepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "ownedByViewer" "Boolean" Jsont.bool owned_by_viewer;
        Field.opt "orderBy" "StarOrder" Input.jsont
          (order_by : Types.star_order option);
      ]
    sel

(** The user's description of what they're currently doing. *)
let status (sel : ('a, Types.user_status) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "status" "UserStatus" Field.named sel

(** Suggested names for user lists *)
let suggested_list_names (sel : ('a, Types.user_list_suggestion) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "suggestedListNames" "UserListSuggestion"
    Field.(non_null (list (non_null named)))
    sel

(** Repositories the user has contributed to, ordered by contribution rank, plus repositories the user has created

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [since]: How far back in time to fetch contributed repositories}} *)
let top_repositories ?after ?before ?first ?last
    ~(order_by : Types.repository_order) ?since
    (sel : ('a, Types.repository_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "topRepositories" "RepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "orderBy" "RepositoryOrder!" Input.jsont order_by;
        Field.opt "since" "DateTime" Scalar.date_time since;
      ]
    sel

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

(** The user's Twitter username. *)
let twitter_username : (string option, t) Selection.t =
  Field.scalar "twitterUsername" "String" Field.named Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this user *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Whether the request returns publicly visible information or privately visible information about the user *)
let user_view_type : (Types.user_view_type, t) Selection.t =
  Field.scalar "userViewType" "UserViewType"
    Field.(non_null named)
    User_view_type.jsont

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

(** Whether or not the viewer is able to follow the user. *)
let viewer_can_follow : (bool, t) Selection.t =
  Field.scalar "viewerCanFollow" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the viewer is able to sponsor this user/organization. *)
let viewer_can_sponsor : (bool, t) Selection.t =
  Field.scalar "viewerCanSponsor" "Boolean" Field.(non_null named) Jsont.bool

(** Channel value for subscribing to live updates for session creations. *)
let viewer_copilot_agent_creates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentCreatesChannel" "String" Field.named
    Jsont.string

(** Channel value for subscribing to live updates for session log updates. *)
let viewer_copilot_agent_log_updates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentLogUpdatesChannel" "String" Field.named
    Jsont.string

(** Channel value for subscribing to live updates for task updates. *)
let viewer_copilot_agent_task_updates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentTaskUpdatesChannel" "String" Field.named
    Jsont.string

(** Channel value for subscribing to live updates for session updates. *)
let viewer_copilot_agent_updates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentUpdatesChannel" "String" Field.named
    Jsont.string

(** Whether or not this user is followed by the viewer. Inverse of isFollowingViewer. *)
let viewer_is_following : (bool, t) Selection.t =
  Field.scalar "viewerIsFollowing" "Boolean" Field.(non_null named) Jsont.bool

(** True if the viewer is sponsoring this user/organization. *)
let viewer_is_sponsoring : (bool, t) Selection.t =
  Field.scalar "viewerIsSponsoring" "Boolean" Field.(non_null named) Jsont.bool

(** A list of repositories the given user is watching.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy. Internal repositories are considered private; consider using the visibility argument if only internal repositories are needed. Cannot be combined with the visibility argument.}
 {- [visibility]: If non-null, filters repositories according to visibility. Cannot be combined with the privacy argument.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [affiliations]: Affiliation options for repositories returned from the connection. If none specified, the results will include repositories for which the current viewer is an owner or collaborator, or member.}
 {- [owner_affiliations]: Array of owner's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the organization or user being viewed owns.}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues_enabled]: If non-null, filters repositories according to whether they have issues enabled}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let watching ?privacy ?visibility ?order_by ?affiliations ?owner_affiliations
    ?is_locked ?has_issues_enabled ?after ?before ?first ?last
    (sel : ('a, Types.repository_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "watching" "RepositoryConnection"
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
      ]
    sel

(** A URL pointing to the user's public website/blog. *)
let website_url : (Types.uri option, t) Selection.t =
  Field.scalar "websiteUrl" "URI" Field.named Uri.jsont

(** [commit_comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let commit_comments_paged ?after ?first
    (sel : ('a, Types.commit_comment) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"User"
    (fun after -> commit_comments ?after ?first (Connection.page sel))
    after

(** [enterprises] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the User's enterprises.}
 {- [membership_type]: Filter enterprises returned based on the user's membership type.}} *)
let enterprises_paged ?after ?first ?order_by ?membership_type
    (sel : ('a, Types.enterprise) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      Connection.or_empty
        (enterprises ?after ?first ?order_by ?membership_type
           (Connection.page sel)))
    after

(** [followers] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let followers_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> followers ?after ?first (Connection.page sel))
    after

(** [following] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let following_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> following ?after ?first (Connection.page sel))
    after

(** [gist_comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let gist_comments_paged ?after ?first
    (sel : ('a, Types.gist_comment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> gist_comments ?after ?first (Connection.page sel))
    after

(** [gists] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [privacy]: Filters Gists according to privacy.}
 {- [order_by]: Ordering options for gists returned from the connection}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let gists_paged ?privacy ?order_by ?after ?first
    (sel : ('a, Types.gist) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> gists ?privacy ?order_by ?after ?first (Connection.page sel))
    after

(** [issue_comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for issue comments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let issue_comments_paged ?order_by ?after ?first
    (sel : ('a, Types.issue_comment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> issue_comments ?order_by ?after ?first (Connection.page sel))
    after

(** [issue_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for issue fields returned from the connection.}} *)
let issue_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_fields) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
    (fun after ->
      Connection.or_empty
        (issue_types ?after ?first ?order_by (Connection.page sel)))
    after

(** [issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let issues_paged ?order_by ?labels ?states ?filter_by ?after ?first
    (sel : ('a, Types.issue) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      issues ?order_by ?labels ?states ?filter_by ?after ?first
        (Connection.page sel))
    after

(** [lifetime_received_sponsorship_values] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for results returned from the connection.}} *)
let lifetime_received_sponsorship_values_paged ?after ?first ?order_by
    (sel : ('a, Types.sponsor_and_lifetime_value) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      lifetime_received_sponsorship_values ?after ?first ?order_by
        (Connection.page sel))
    after

(** [lists] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let lists_paged ?after ?first (sel : ('a, Types.user_list) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> lists ?after ?first (Connection.page sel))
    after

(** [organizations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for the User's organizations.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let organizations_paged ?order_by ?after ?first
    (sel : ('a, Types.organization) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> organizations ?order_by ?after ?first (Connection.page sel))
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
  Page.field ~typename:"User"
    (fun after ->
      packages ?after ?first ?names ?repository_id ?package_type ?order_by
        (Connection.page sel))
    after

(** [pinnable_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [types]: Filter the types of pinnable items that are returned.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pinnable_items_paged ?types ?after ?first
    (sel : ('a, Types.pinnable_item) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> pinnable_items ?types ?after ?first (Connection.page sel))
    after

(** [pinned_issue_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: The order in which to return pinned issue fields.}} *)
let pinned_issue_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_fields) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
    (fun after -> pinned_items ?types ?after ?first (Connection.page sel))
    after

(** [planning_statuses] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let planning_statuses_paged ?after ?first
    (sel : ('a, Types.planning_status) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
    (fun after ->
      projects_v2 ?query ?order_by ?min_permission_level ?after ?first
        (Connection.page sel))
    after

(** [public_keys] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let public_keys_paged ?after ?first (sel : ('a, Types.public_key) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after -> public_keys ?after ?first (Connection.page sel))
    after

(** [pull_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pull_requests_paged ?states ?labels ?head_ref_name ?base_ref_name ?order_by
    ?after ?first (sel : ('a, Types.pull_request) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      pull_requests ?states ?labels ?head_ref_name ?base_ref_name ?order_by
        ?after ?first (Connection.page sel))
    after

(** [recent_projects] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let recent_projects_paged ?after ?first
    (sel : ('a, Types.project_v2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
    (fun after ->
      repositories ?privacy ?visibility ?order_by ?affiliations
        ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?first
        ?is_archived ?is_fork (Connection.page sel))
    after

(** [repositories_contributed_to] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues]: If non-null, filters repositories according to whether they have issues enabled}
 {- [include_user_repositories]: If true, include user repositories}
 {- [contribution_types]: If non-null, include only the specified types of contributions. The GitHub.com UI uses \[COMMIT, ISSUE, PULL_REQUEST, REPOSITORY\]}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let repositories_contributed_to_paged ?privacy ?order_by ?is_locked ?has_issues
    ?include_user_repositories ?contribution_types ?after ?first
    (sel : ('a, Types.repository) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      repositories_contributed_to ?privacy ?order_by ?is_locked ?has_issues
        ?include_user_repositories ?contribution_types ?after ?first
        (Connection.page sel))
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
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
    (fun after ->
      repository_discussions ?after ?first ?order_by ?repository_id ?answered
        ?states (Connection.page sel))
    after

(** [saved_replies] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: The field to order saved replies by.}} *)
let saved_replies_paged ?after ?first ?order_by
    (sel : ('a, Types.saved_reply) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      Connection.or_empty
        (saved_replies ?after ?first ?order_by (Connection.page sel)))
    after

(** [social_accounts] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let social_accounts_paged ?after ?first
    (sel : ('a, Types.social_account) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"User"
    (fun after -> social_accounts ?after ?first (Connection.page sel))
    after

(** [sponsoring] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the users and organizations returned from the connection.}} *)
let sponsoring_paged ?after ?first ?order_by
    (sel : ('a, Types.sponsor) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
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
  Page.field ~typename:"User"
    (fun after ->
      sponsorships_as_sponsor ?after ?first ?order_by ?maintainer_logins
        ?active_only (Connection.page sel))
    after

(** [starred_repositories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [owned_by_viewer]: Filters starred repositories to only return repositories owned by the viewer.}
 {- [order_by]: Order for connection}} *)
let starred_repositories_paged ?after ?first ?owned_by_viewer ?order_by
    (sel : ('a, Types.repository) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      starred_repositories ?after ?first ?owned_by_viewer ?order_by
        (Connection.page sel))
    after

(** [top_repositories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [since]: How far back in time to fetch contributed repositories}} *)
let top_repositories_paged ?after ?first ~(order_by : Types.repository_order)
    ?since (sel : ('a, Types.repository) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      top_repositories ?after ?first ~order_by ?since (Connection.page sel))
    after

(** [watching] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy. Internal repositories are considered private; consider using the visibility argument if only internal repositories are needed. Cannot be combined with the visibility argument.}
 {- [visibility]: If non-null, filters repositories according to visibility. Cannot be combined with the privacy argument.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [affiliations]: Affiliation options for repositories returned from the connection. If none specified, the results will include repositories for which the current viewer is an owner or collaborator, or member.}
 {- [owner_affiliations]: Array of owner's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the organization or user being viewed owns.}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues_enabled]: If non-null, filters repositories according to whether they have issues enabled}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let watching_paged ?privacy ?visibility ?order_by ?affiliations
    ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?first
    (sel : ('a, Types.repository) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"User"
    (fun after ->
      watching ?privacy ?visibility ?order_by ?affiliations ?owner_affiliations
        ?is_locked ?has_issues_enabled ?after ?first (Connection.page sel))
    after
