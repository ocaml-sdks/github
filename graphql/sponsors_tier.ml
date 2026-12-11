(** The object type [SponsorsTier].

A GitHub Sponsors tier associated with a GitHub Sponsors listing. *)

open Graphql_select

type t = Types.sponsors_tier

(** SponsorsTier information only visible to users that can administer the associated Sponsors listing. *)
let admin_info (sel : ('a, Types.sponsors_tier_admin_info) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "adminInfo" "SponsorsTierAdminInfo" Field.named sel

(** Get a different tier for this tier's maintainer that is at the same frequency as this tier but with an equal or lesser cost. Returns the published tier with the monthly price closest to this tier's without going over. *)
let closest_lesser_value_tier (sel : ('a, Types.sponsors_tier) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "closestLesserValueTier" "SponsorsTier" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The description of the tier. *)
let description : (string, t) Selection.t =
  Field.scalar "description" "String" Field.(non_null named) Jsont.string

(** The tier description rendered to HTML *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHTML" "HTML" Field.(non_null named) Html.jsont

(** The Node ID of the SponsorsTier object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether this tier was chosen at checkout time by the sponsor rather than defined ahead of time by the maintainer who manages the Sponsors listing. *)
let is_custom_amount : (bool, t) Selection.t =
  Field.scalar "isCustomAmount" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this tier is only for use with one-time sponsorships. *)
let is_one_time : (bool, t) Selection.t =
  Field.scalar "isOneTime" "Boolean" Field.(non_null named) Jsont.bool

(** How much this tier costs per month in cents. *)
let monthly_price_in_cents : (int64, t) Selection.t =
  Field.scalar "monthlyPriceInCents" "Int" Field.(non_null named) Scalar.int

(** How much this tier costs per month in USD. *)
let monthly_price_in_dollars : (int, t) Selection.t =
  Field.scalar "monthlyPriceInDollars" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The name of the tier. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The sponsors listing that this tier belongs to. *)
let sponsors_listing (sel : ('a, Types.sponsors_listing) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorsListing" "SponsorsListing" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [SponsorsTier] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"SponsorsTier" sel ids
