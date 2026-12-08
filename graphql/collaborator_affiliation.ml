(** The enum [CollaboratorAffiliation].

Collaborators affiliation level with a subject.

{ul
 {- [`OUTSIDE]: All outside collaborators of an organization-owned subject.}
 {- [`DIRECT]: All collaborators with permissions to an organization-owned subject, regardless of organization membership status.}
 {- [`ALL]: All collaborators the authenticated user can see.}} *)

type t = Types.collaborator_affiliation

let to_string : t -> string = function
  | `OUTSIDE -> "OUTSIDE"
  | `DIRECT -> "DIRECT"
  | `ALL -> "ALL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OUTSIDE" -> `OUTSIDE
  | "DIRECT" -> `DIRECT
  | "ALL" -> `ALL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollaboratorAffiliation" ~dec:of_string ~enc:to_string
         Jsont.string))
