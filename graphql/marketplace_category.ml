(** The object type [MarketplaceCategory].

A public description of a Marketplace category. *)

open Graphql_select

type t = Types.marketplace_category

(** The category's description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The technical description of how apps listed in this category work with GitHub. *)
let how_it_works : (string option, t) Selection.t =
  Field.scalar "howItWorks" "String" Field.named Jsont.string

(** The Node ID of the MarketplaceCategory object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The category's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** How many Marketplace listings have this as their primary category. *)
let primary_listing_count : (int, t) Selection.t =
  Field.scalar "primaryListingCount" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The HTTP path for this Marketplace category. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** How many Marketplace listings have this as their secondary category. *)
let secondary_listing_count : (int, t) Selection.t =
  Field.scalar "secondaryListingCount" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The short name of the category used in its URL. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** The HTTP URL for this Marketplace category. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [MarketplaceCategory] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MarketplaceCategory" sel ids
