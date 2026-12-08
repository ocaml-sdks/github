(** The enum [SponsorsListingFeaturedItemFeatureableType].

The different kinds of records that can be featured on a GitHub Sponsors profile page.

{ul
 {- [`REPOSITORY]: A repository owned by the user or organization with the GitHub Sponsors profile.}
 {- [`USER]: A user who belongs to the organization with the GitHub Sponsors profile.}} *)

type t = Types.sponsors_listing_featured_item_featureable_type

let to_string : t -> string = function
  | `REPOSITORY -> "REPOSITORY"
  | `USER -> "USER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "REPOSITORY" -> `REPOSITORY
  | "USER" -> `USER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorsListingFeaturedItemFeatureableType"
         ~dec:of_string ~enc:to_string Jsont.string))
