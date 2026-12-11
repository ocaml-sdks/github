(** The object type [MarketplaceListing].

A listing in the GitHub integration marketplace. *)

open Graphql_select

type t = Types.marketplace_listing

(** The GitHub App this listing represents. *)
let app (sel : ('a, Types.app) Selection.t) : ('a option, t) Selection.t =
  Field.obj "app" "App" Field.named sel

(** URL to the listing owner's company site. *)
let company_url : (Types.uri option, t) Selection.t =
  Field.scalar "companyUrl" "URI" Field.named Uri.jsont

(** The HTTP path for configuring access to the listing's integration or OAuth app *)
let configuration_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "configurationResourcePath" "URI"
    Field.(non_null named)
    Uri.jsont

(** The HTTP URL for configuring access to the listing's integration or OAuth app *)
let configuration_url : (Types.uri, t) Selection.t =
  Field.scalar "configurationUrl" "URI" Field.(non_null named) Uri.jsont

(** URL to the listing's documentation. *)
let documentation_url : (Types.uri option, t) Selection.t =
  Field.scalar "documentationUrl" "URI" Field.named Uri.jsont

(** The listing's detailed description. *)
let extended_description : (string option, t) Selection.t =
  Field.scalar "extendedDescription" "String" Field.named Jsont.string

(** The listing's detailed description rendered to HTML. *)
let extended_description_html : (Types.html, t) Selection.t =
  Field.scalar "extendedDescriptionHTML" "HTML"
    Field.(non_null named)
    Html.jsont

(** The listing's introductory description. *)
let full_description : (string, t) Selection.t =
  Field.scalar "fullDescription" "String" Field.(non_null named) Jsont.string

(** The listing's introductory description rendered to HTML. *)
let full_description_html : (Types.html, t) Selection.t =
  Field.scalar "fullDescriptionHTML" "HTML" Field.(non_null named) Html.jsont

(** Does this listing have any plans with a free trial? *)
let has_published_free_trial_plans : (bool, t) Selection.t =
  Field.scalar "hasPublishedFreeTrialPlans" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Does this listing have a terms of service link? *)
let has_terms_of_service : (bool, t) Selection.t =
  Field.scalar "hasTermsOfService" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the creator of the app is a verified org *)
let has_verified_owner : (bool, t) Selection.t =
  Field.scalar "hasVerifiedOwner" "Boolean" Field.(non_null named) Jsont.bool

(** A technical description of how this app works with GitHub. *)
let how_it_works : (string option, t) Selection.t =
  Field.scalar "howItWorks" "String" Field.named Jsont.string

(** The listing's technical description rendered to HTML. *)
let how_it_works_html : (Types.html, t) Selection.t =
  Field.scalar "howItWorksHTML" "HTML" Field.(non_null named) Html.jsont

(** The Node ID of the MarketplaceListing object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** URL to install the product to the viewer's account or organization. *)
let installation_url : (Types.uri option, t) Selection.t =
  Field.scalar "installationUrl" "URI" Field.named Uri.jsont

(** Whether this listing's app has been installed for the current viewer *)
let installed_for_viewer : (bool, t) Selection.t =
  Field.scalar "installedForViewer" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this listing has been removed from the Marketplace. *)
let is_archived : (bool, t) Selection.t =
  Field.scalar "isArchived" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this listing is still an editable draft that has not been submitted for review and is not publicly visible in the Marketplace. *)
let is_draft : (bool, t) Selection.t =
  Field.scalar "isDraft" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the product this listing represents is available as part of a paid plan. *)
let is_paid : (bool, t) Selection.t =
  Field.scalar "isPaid" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this listing has been approved for display in the Marketplace. *)
let is_public : (bool, t) Selection.t =
  Field.scalar "isPublic" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this listing has been rejected by GitHub for display in the Marketplace. *)
let is_rejected : (bool, t) Selection.t =
  Field.scalar "isRejected" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this listing has been approved for unverified display in the Marketplace. *)
let is_unverified : (bool, t) Selection.t =
  Field.scalar "isUnverified" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this draft listing has been submitted for review for approval to be unverified in the Marketplace. *)
let is_unverified_pending : (bool, t) Selection.t =
  Field.scalar "isUnverifiedPending" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this draft listing has been submitted for review from GitHub for approval to be verified in the Marketplace. *)
let is_verification_pending_from_draft : (bool, t) Selection.t =
  Field.scalar "isVerificationPendingFromDraft" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether this unverified listing has been submitted for review from GitHub for approval to be verified in the Marketplace. *)
let is_verification_pending_from_unverified : (bool, t) Selection.t =
  Field.scalar "isVerificationPendingFromUnverified" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether this listing has been approved for verified display in the Marketplace. *)
let is_verified : (bool, t) Selection.t =
  Field.scalar "isVerified" "Boolean" Field.(non_null named) Jsont.bool

(** The hex color code, without the leading '#', for the logo background. *)
let logo_background_color : (string, t) Selection.t =
  Field.scalar "logoBackgroundColor" "String"
    Field.(non_null named)
    Jsont.string

(** URL for the listing's logo image.

{ul
 {- [size]: The size in pixels of the resulting square image.}} *)
let logo_url ?size () : (Types.uri option, t) Selection.t =
  Field.scalar "logoUrl" "URI" Field.named
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The listing's full name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The listing's very short description without a trailing period or ampersands. *)
let normalized_short_description : (string, t) Selection.t =
  Field.scalar "normalizedShortDescription" "String"
    Field.(non_null named)
    Jsont.string

(** URL to the listing's detailed pricing. *)
let pricing_url : (Types.uri option, t) Selection.t =
  Field.scalar "pricingUrl" "URI" Field.named Uri.jsont

(** The category that best describes the listing. *)
let primary_category (sel : ('a, Types.marketplace_category) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "primaryCategory" "MarketplaceCategory" Field.(non_null named) sel

(** URL to the listing's privacy policy, may return an empty string for listings that do not require a privacy policy URL. *)
let privacy_policy_url : (Types.uri, t) Selection.t =
  Field.scalar "privacyPolicyUrl" "URI" Field.(non_null named) Uri.jsont

(** The HTTP path for the Marketplace listing. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The URLs for the listing's screenshots. *)
let screenshot_urls : (string option list, t) Selection.t =
  Field.scalar "screenshotUrls" "String"
    Field.(non_null (list named))
    Jsont.string

(** An alternate category that describes the listing. *)
let secondary_category (sel : ('a, Types.marketplace_category) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "secondaryCategory" "MarketplaceCategory" Field.named sel

(** The listing's very short description. *)
let short_description : (string, t) Selection.t =
  Field.scalar "shortDescription" "String" Field.(non_null named) Jsont.string

(** The short name of the listing used in its URL. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** URL to the listing's status page. *)
let status_url : (Types.uri option, t) Selection.t =
  Field.scalar "statusUrl" "URI" Field.named Uri.jsont

(** An email address for support for this listing's app. *)
let support_email : (string option, t) Selection.t =
  Field.scalar "supportEmail" "String" Field.named Jsont.string

(** Either a URL or an email address for support for this listing's app, may return an empty string for listings that do not require a support URL. *)
let support_url : (Types.uri, t) Selection.t =
  Field.scalar "supportUrl" "URI" Field.(non_null named) Uri.jsont

(** URL to the listing's terms of service. *)
let terms_of_service_url : (Types.uri option, t) Selection.t =
  Field.scalar "termsOfServiceUrl" "URI" Field.named Uri.jsont

(** The HTTP URL for the Marketplace listing. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Can the current viewer add plans for this Marketplace listing. *)
let viewer_can_add_plans : (bool, t) Selection.t =
  Field.scalar "viewerCanAddPlans" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current viewer approve this Marketplace listing. *)
let viewer_can_approve : (bool, t) Selection.t =
  Field.scalar "viewerCanApprove" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current viewer delist this Marketplace listing. *)
let viewer_can_delist : (bool, t) Selection.t =
  Field.scalar "viewerCanDelist" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current viewer edit this Marketplace listing. *)
let viewer_can_edit : (bool, t) Selection.t =
  Field.scalar "viewerCanEdit" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current viewer edit the primary and secondary category of this Marketplace listing. *)
let viewer_can_edit_categories : (bool, t) Selection.t =
  Field.scalar "viewerCanEditCategories" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Can the current viewer edit the plans for this Marketplace listing. *)
let viewer_can_edit_plans : (bool, t) Selection.t =
  Field.scalar "viewerCanEditPlans" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current viewer return this Marketplace listing to draft state so it becomes editable again. *)
let viewer_can_redraft : (bool, t) Selection.t =
  Field.scalar "viewerCanRedraft" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current viewer reject this Marketplace listing by returning it to an editable draft state or rejecting it entirely. *)
let viewer_can_reject : (bool, t) Selection.t =
  Field.scalar "viewerCanReject" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current viewer request this listing be reviewed for display in the Marketplace as verified. *)
let viewer_can_request_approval : (bool, t) Selection.t =
  Field.scalar "viewerCanRequestApproval" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Indicates whether the current user has an active subscription to this Marketplace listing. *)
let viewer_has_purchased : (bool, t) Selection.t =
  Field.scalar "viewerHasPurchased" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the current user has purchased a subscription to this Marketplace listing for all of the organizations the user owns. *)
let viewer_has_purchased_for_all_organizations : (bool, t) Selection.t =
  Field.scalar "viewerHasPurchasedForAllOrganizations" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Does the current viewer role allow them to administer this Marketplace listing. *)
let viewer_is_listing_admin : (bool, t) Selection.t =
  Field.scalar "viewerIsListingAdmin" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [MarketplaceListing] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MarketplaceListing" sel ids
