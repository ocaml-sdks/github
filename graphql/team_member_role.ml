(** The enum [TeamMemberRole].

The possible team member roles; either 'maintainer' or 'member'.

{ul
 {- [`MAINTAINER]: A team maintainer has permission to add and remove team members.}
 {- [`MEMBER]: A team member has no administrative permissions on the team.}} *)

type t = Types.team_member_role

let to_string : t -> string = function
  | `MAINTAINER -> "MAINTAINER"
  | `MEMBER -> "MEMBER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MAINTAINER" -> `MAINTAINER
  | "MEMBER" -> `MEMBER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamMemberRole" ~dec:of_string ~enc:to_string
         Jsont.string))
