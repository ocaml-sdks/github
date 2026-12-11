(** The object type [SponsorsListing].

A GitHub Sponsors listing. *)

open Graphql_select

type t = Types.sponsors_listing

(** The current goal the maintainer is trying to reach with GitHub Sponsors, if any. *)
let active_goal (sel : ('a, Types.sponsors_goal) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "activeGoal" "SponsorsGoal" Field.named sel

(** The Stripe Connect account currently in use for payouts for this Sponsors listing, if any. Will only return a value when queried by the maintainer themselves, or by an admin of the sponsorable organization. *)
let active_stripe_connect_account
    (sel : ('a, Types.stripe_connect_account) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "activeStripeConnectAccount" "StripeConnectAccount" Field.named sel

(** The name of the country or region with the maintainer's bank account or fiscal host. Will only return a value when queried by the maintainer themselves, or by an admin of the sponsorable organization. *)
let billing_country_or_region : (string option, t) Selection.t =
  Field.scalar "billingCountryOrRegion" "String" Field.named Jsont.string

(** The email address used by GitHub to contact the sponsorable about their GitHub Sponsors profile. Will only return a value when queried by the maintainer themselves, or by an admin of the sponsorable organization. *)
let contact_email_address : (string option, t) Selection.t =
  Field.scalar "contactEmailAddress" "String" Field.named Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP path for the Sponsors dashboard for this Sponsors listing. *)
let dashboard_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "dashboardResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for the Sponsors dashboard for this Sponsors listing. *)
let dashboard_url : (Types.uri, t) Selection.t =
  Field.scalar "dashboardUrl" "URI" Field.(non_null named) Uri.jsont

(** The records featured on the GitHub Sponsors profile.

{ul
 {- [featureable_types]: The types of featured items to return.}} *)
let featured_items ?featureable_types
    (sel : ('a, Types.sponsors_listing_featured_item) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "featuredItems" "SponsorsListingFeaturedItem"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "featureableTypes"
          "[SponsorsListingFeaturedItemFeatureableType!]"
          (Jsont.list Sponsors_listing_featured_item_featureable_type.jsont)
          featureable_types;
      ]
    sel

(** The fiscal host used for payments, if any. Will only return a value when queried by the maintainer themselves, or by an admin of the sponsorable organization. *)
let fiscal_host (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "fiscalHost" "Organization" Field.named sel

(** The full description of the listing. *)
let full_description : (string, t) Selection.t =
  Field.scalar "fullDescription" "String" Field.(non_null named) Jsont.string

(** The full description of the listing rendered to HTML. *)
let full_description_html : (Types.html, t) Selection.t =
  Field.scalar "fullDescriptionHTML" "HTML" Field.(non_null named) Html.jsont

(** The Node ID of the SponsorsListing object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether this listing is publicly visible. *)
let is_public : (bool, t) Selection.t =
  Field.scalar "isPublic" "Boolean" Field.(non_null named) Jsont.bool

(** The listing's full name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** A future date on which this listing is eligible to receive a payout. *)
let next_payout_date : (Ptime.date option, t) Selection.t =
  Field.scalar "nextPayoutDate" "Date" Field.named Scalar.date

(** The name of the country or region where the maintainer resides. Will only return a value when queried by the maintainer themselves, or by an admin of the sponsorable organization. *)
let residence_country_or_region : (string option, t) Selection.t =
  Field.scalar "residenceCountryOrRegion" "String" Field.named Jsont.string

(** The HTTP path for this Sponsors listing. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The short description of the listing. *)
let short_description : (string, t) Selection.t =
  Field.scalar "shortDescription" "String" Field.(non_null named) Jsont.string

(** The short name of the listing. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** The entity this listing represents who can be sponsored on GitHub Sponsors. *)
let sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorable" "Sponsorable" Field.(non_null named) sel

(** The tiers for this GitHub Sponsors profile.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for Sponsors tiers returned from the connection.}
 {- [include_unpublished]: Whether to include tiers that aren't published. Only admins of the Sponsors listing can see draft tiers. Only admins of the Sponsors listing and viewers who are currently sponsoring on a retired tier can see those retired tiers. Defaults to including only published tiers, which are visible to anyone who can see the GitHub Sponsors profile.}} *)
let tiers ?after ?before ?first ?last ?order_by ?include_unpublished
    (sel : ('a, Types.sponsors_tier_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "tiers" "SponsorsTierConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "SponsorsTierOrder" Input.jsont
          (order_by : Types.sponsors_tier_order option);
        Field.opt "includeUnpublished" "Boolean" Jsont.bool include_unpublished;
      ]
    sel

(** The HTTP URL for this Sponsors listing. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [tiers] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for Sponsors tiers returned from the connection.}
 {- [include_unpublished]: Whether to include tiers that aren't published. Only admins of the Sponsors listing can see draft tiers. Only admins of the Sponsors listing and viewers who are currently sponsoring on a retired tier can see those retired tiers. Defaults to including only published tiers, which are visible to anyone who can see the GitHub Sponsors profile.}} *)
let tiers_paged ?after ?first ?order_by ?include_unpublished
    (sel : ('a, Types.sponsors_tier) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"SponsorsListing"
    (fun after ->
      Connection.or_empty
        (tiers ?after ?first ?order_by ?include_unpublished
           (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [SponsorsListing] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"SponsorsListing" sel ids
