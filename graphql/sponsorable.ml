(** The interface [Sponsorable].

Entities that can sponsor or be sponsored through GitHub Sponsors. *)

open Graphql_select

type t = Types.sponsorable

(** The estimated next GitHub Sponsors payout for this user/organization in cents (USD). *)
let estimated_next_sponsors_payout_in_cents : (int64, t) Selection.t =
  Field.scalar "estimatedNextSponsorsPayoutInCents" "Int"
    Field.(non_null named)
    Scalar.int

(** True if this user/organization has a GitHub Sponsors listing. *)
let has_sponsors_listing : (bool, t) Selection.t =
  Field.scalar "hasSponsorsListing" "Boolean" Field.(non_null named) Jsont.bool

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

(** The estimated monthly GitHub Sponsors income for this user/organization in cents (USD). *)
let monthly_estimated_sponsors_income_in_cents : (int64, t) Selection.t =
  Field.scalar "monthlyEstimatedSponsorsIncomeInCents" "Int"
    Field.(non_null named)
    Scalar.int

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

(** Whether or not the viewer is able to sponsor this user/organization. *)
let viewer_can_sponsor : (bool, t) Selection.t =
  Field.scalar "viewerCanSponsor" "Boolean" Field.(non_null named) Jsont.bool

(** True if the viewer is sponsoring this user/organization. *)
let viewer_is_sponsoring : (bool, t) Selection.t =
  Field.scalar "viewerIsSponsoring" "Boolean" Field.(non_null named) Jsont.bool

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

(** [on_actor sel] is [sel] on the objects that implement [Actor], and [None] on the others. *)
let on_actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Actor" [ "Organization"; "User" ] sel

(** [on_agentic sel] is [sel] on the objects that implement [Agentic], and [None] on the others. *)
let on_agentic (sel : ('a, Types.agentic) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Agentic" [ "User" ] sel

(** [on_member_statusable sel] is [sel] on the objects that implement [MemberStatusable], and [None] on the others. *)
let on_member_statusable (sel : ('a, Types.member_statusable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberStatusable" [ "Organization" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "Organization"; "User" ] sel

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "Organization"; "User" ] sel

(** [on_profile_owner sel] is [sel] on the objects that implement [ProfileOwner], and [None] on the others. *)
let on_profile_owner (sel : ('a, Types.profile_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProfileOwner" [ "Organization"; "User" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "Organization"; "User" ] sel

(** [on_project_v2_owner sel] is [sel] on the objects that implement [ProjectV2Owner], and [None] on the others. *)
let on_project_v2_owner (sel : ('a, Types.project_v2_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Owner" [ "Organization"; "User" ] sel

(** [on_project_v2_recent sel] is [sel] on the objects that implement [ProjectV2Recent], and [None] on the others. *)
let on_project_v2_recent (sel : ('a, Types.project_v2_recent) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Recent" [ "Organization"; "User" ] sel

(** [on_repository_discussion_author sel] is [sel] on the objects that implement [RepositoryDiscussionAuthor], and [None] on the others. *)
let on_repository_discussion_author
    (sel : ('a, Types.repository_discussion_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionAuthor" [ "Organization"; "User" ] sel

(** [on_repository_discussion_comment_author sel] is [sel] on the objects that implement [RepositoryDiscussionCommentAuthor], and [None] on the others. *)
let on_repository_discussion_comment_author
    (sel : ('a, Types.repository_discussion_comment_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionCommentAuthor" [ "Organization"; "User" ] sel

(** [on_repository_owner sel] is [sel] on the objects that implement [RepositoryOwner], and [None] on the others. *)
let on_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryOwner" [ "Organization"; "User" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable" [ "Organization"; "User" ] sel
