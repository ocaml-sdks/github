(** The enum [PullRequestCreationPolicy].

The policy controlling who can create pull requests in a repository.

{ul
 {- [`ALL]: Anyone can create pull requests.}
 {- [`COLLABORATORS_ONLY]: Only collaborators can create pull requests.}} *)

type t = Types.pull_request_creation_policy

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `COLLABORATORS_ONLY -> "COLLABORATORS_ONLY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "COLLABORATORS_ONLY" -> `COLLABORATORS_ONLY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestCreationPolicy" ~dec:of_string ~enc:to_string
         Jsont.string))
