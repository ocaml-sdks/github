(** The enum [IssueCreationPolicy].

The policy controlling who can create issues in a repository.

{ul
 {- [`ALL]: Anyone can create issues.}
 {- [`COLLABORATORS_ONLY]: Only collaborators can create issues.}} *)

type t = Types.issue_creation_policy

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
      (Jsont.map ~kind:"IssueCreationPolicy" ~dec:of_string ~enc:to_string
         Jsont.string))
