(** The enum [PullRequestMergeMethod].

Represents available types of methods to use when merging a pull request.

{ul
 {- [`MERGE]: Add all commits from the head branch to the base branch with a merge commit.}
 {- [`SQUASH]: Combine all commits from the head branch into a single commit in the base branch.}
 {- [`REBASE]: Add all commits from the head branch onto the base branch individually.}} *)

type t = Types.pull_request_merge_method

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
      (Jsont.map ~kind:"PullRequestMergeMethod" ~dec:of_string ~enc:to_string
         Jsont.string))
