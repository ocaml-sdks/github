(** The enum [RepositoryCustomPropertyValuesEditableBy].

The allowed actors who can edit the values of a custom property.

{ul
 {- [`ORG_ACTORS]: The organization actors.}
 {- [`ORG_AND_REPO_ACTORS]: The organization and repository actors.}} *)

type t = Types.repository_custom_property_values_editable_by

let to_string : t -> string = function
  | `ORG_ACTORS -> "ORG_ACTORS"
  | `ORG_AND_REPO_ACTORS -> "ORG_AND_REPO_ACTORS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ORG_ACTORS" -> `ORG_ACTORS
  | "ORG_AND_REPO_ACTORS" -> `ORG_AND_REPO_ACTORS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryCustomPropertyValuesEditableBy" ~dec:of_string
         ~enc:to_string Jsont.string))
