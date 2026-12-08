(** The enum [TeamMembershipType].

Defines which types of team members are included in the returned list. Can be one of IMMEDIATE, CHILD_TEAM or ALL.

{ul
 {- [`IMMEDIATE]: Includes only immediate members of the team.}
 {- [`CHILD_TEAM]: Includes only child team members for the team.}
 {- [`ALL]: Includes immediate and child team members for the team.}} *)

type t = Types.team_membership_type

let to_string : t -> string = function
  | `IMMEDIATE -> "IMMEDIATE"
  | `CHILD_TEAM -> "CHILD_TEAM"
  | `ALL -> "ALL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "IMMEDIATE" -> `IMMEDIATE
  | "CHILD_TEAM" -> `CHILD_TEAM
  | "ALL" -> `ALL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamMembershipType" ~dec:of_string ~enc:to_string
         Jsont.string))
