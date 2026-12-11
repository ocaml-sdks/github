(** The object type [SponsorsListingFeaturedItem].

A record that is promoted on a GitHub Sponsors profile. *)

open Graphql_select

type t = Types.sponsors_listing_featured_item

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Will either be a description from the sponsorable maintainer about why they featured this item, or the item's description itself, such as a user's bio from their GitHub profile page. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The record that is featured on the GitHub Sponsors profile. *)
let featureable
    (sel : ('a, Types.sponsors_listing_featureable_item) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "featureable" "SponsorsListingFeatureableItem"
    Field.(non_null named)
    sel

(** The Node ID of the SponsorsListingFeaturedItem object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The position of this featured item on the GitHub Sponsors profile with a lower position indicating higher precedence. Starts at 1. *)
let position : (int, t) Selection.t =
  Field.scalar "position" "Int" Field.(non_null named) Scalar.small_int

(** The GitHub Sponsors profile that features this record. *)
let sponsors_listing (sel : ('a, Types.sponsors_listing) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorsListing" "SponsorsListing" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [SponsorsListingFeaturedItem] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"SponsorsListingFeaturedItem" sel ids
