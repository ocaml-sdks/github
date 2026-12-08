(** The enum [RepositoryInteractionLimitOrigin].

Indicates where an interaction limit is configured.

{ul
 {- [`REPOSITORY]: A limit that is configured at the repository level.}
 {- [`ORGANIZATION]: A limit that is configured at the organization level.}
 {- [`USER]: A limit that is configured at the user-wide level.}} *)

type t = Types.repository_interaction_limit_origin

let to_string : t -> string = function
  | `REPOSITORY -> "REPOSITORY"
  | `ORGANIZATION -> "ORGANIZATION"
  | `USER -> "USER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "REPOSITORY" -> `REPOSITORY
  | "ORGANIZATION" -> `ORGANIZATION
  | "USER" -> `USER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryInteractionLimitOrigin" ~dec:of_string
         ~enc:to_string Jsont.string))
