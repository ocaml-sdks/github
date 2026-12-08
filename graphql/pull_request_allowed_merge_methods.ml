(** The enum [PullRequestAllowedMergeMethods].

Array of allowed merge methods. Allowed values include [merge], [squash], and [rebase]. At least one option must be enabled.

{ul
 {- [`MERGE]: Add all commits from the head branch to the base branch with a merge commit.}
 {- [`SQUASH]: Combine all commits from the head branch into a single commit in the base branch.}
 {- [`REBASE]: Add all commits from the head branch onto the base branch individually.}} *)

type t = Types.pull_request_allowed_merge_methods

let to_string : t -> string = function
  | `MERGE -> "MERGE"
  | `SQUASH -> "SQUASH"
  | `REBASE -> "REBASE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MERGE" -> `MERGE
  | "SQUASH" -> `SQUASH
  | "REBASE" -> `REBASE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestAllowedMergeMethods" ~dec:of_string
         ~enc:to_string Jsont.string))
