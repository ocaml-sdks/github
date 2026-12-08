(** The enum [TeamPrivacy].

The possible team privacy values.

{ul
 {- [`SECRET]: A secret team can only be seen by its members.}
 {- [`VISIBLE]: A visible team can be seen and \@mentioned by every member of the organization.}} *)

type t = Types.team_privacy

let to_string : t -> string = function
  | `SECRET -> "SECRET"
  | `VISIBLE -> "VISIBLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SECRET" -> `SECRET
  | "VISIBLE" -> `VISIBLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamPrivacy" ~dec:of_string ~enc:to_string Jsont.string))
