(** The enum [EnterpriseTeamOrganizationSelectionType].

The possible organization selection types for an enterprise team.

{ul
 {- [`DISABLED]: The team is not associated with any organizations.}
 {- [`ALL]: The team is associated with all organizations in the enterprise.}
 {- [`SELECTED]: The team is associated with selected organizations.}} *)

type t = Types.enterprise_team_organization_selection_type

let to_string : t -> string = function
  | `DISABLED -> "DISABLED"
  | `ALL -> "ALL"
  | `SELECTED -> "SELECTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DISABLED" -> `DISABLED
  | "ALL" -> `ALL
  | "SELECTED" -> `SELECTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseTeamOrganizationSelectionType" ~dec:of_string
         ~enc:to_string Jsont.string))
