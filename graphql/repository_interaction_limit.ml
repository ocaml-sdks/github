(** The enum [RepositoryInteractionLimit].

A repository interaction limit.

{ul
 {- [`EXISTING_USERS]: Users that have recently created their account will be unable to interact with the repository.}
 {- [`CONTRIBUTORS_ONLY]: Users that have not previously committed to a repository’s default branch will be unable to interact with the repository.}
 {- [`COLLABORATORS_ONLY]: Users that are not collaborators will not be able to interact with the repository.}
 {- [`NO_LIMIT]: No interaction limits are enabled.}} *)

type t = Types.repository_interaction_limit

let to_string : t -> string = function
  | `EXISTING_USERS -> "EXISTING_USERS"
  | `CONTRIBUTORS_ONLY -> "CONTRIBUTORS_ONLY"
  | `COLLABORATORS_ONLY -> "COLLABORATORS_ONLY"
  | `NO_LIMIT -> "NO_LIMIT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EXISTING_USERS" -> `EXISTING_USERS
  | "CONTRIBUTORS_ONLY" -> `CONTRIBUTORS_ONLY
  | "COLLABORATORS_ONLY" -> `COLLABORATORS_ONLY
  | "NO_LIMIT" -> `NO_LIMIT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryInteractionLimit" ~dec:of_string
         ~enc:to_string Jsont.string))
