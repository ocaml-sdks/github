(** The enum [TeamRole].

The role of a user on a team.

{ul
 {- [`ADMIN]: User has admin rights on the team.}
 {- [`MEMBER]: User is a member of the team.}} *)

type t = Types.team_role

let to_string : t -> string = function
  | `ADMIN -> "ADMIN"
  | `MEMBER -> "MEMBER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ADMIN" -> `ADMIN
  | "MEMBER" -> `MEMBER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamRole" ~dec:of_string ~enc:to_string Jsont.string))
