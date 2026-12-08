(** The enum [RepositoryAffiliation].

The affiliation of a user to a repository

{ul
 {- [`OWNER]: Repositories that are owned by the authenticated user.}
 {- [`COLLABORATOR]: Repositories that the user has been added to as a collaborator.}
 {- [`ORGANIZATION_MEMBER]: Repositories that the user has access to through being a member of an organization. This includes every repository on every team that the user is on.}} *)

type t = Types.repository_affiliation

let to_string : t -> string = function
  | `OWNER -> "OWNER"
  | `COLLABORATOR -> "COLLABORATOR"
  | `ORGANIZATION_MEMBER -> "ORGANIZATION_MEMBER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OWNER" -> `OWNER
  | "COLLABORATOR" -> `COLLABORATOR
  | "ORGANIZATION_MEMBER" -> `ORGANIZATION_MEMBER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryAffiliation" ~dec:of_string ~enc:to_string
         Jsont.string))
