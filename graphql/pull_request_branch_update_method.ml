(** The enum [PullRequestBranchUpdateMethod].

The possible methods for updating a pull request's head branch with the base branch.

{ul
 {- [`MERGE]: Update branch via merge}
 {- [`REBASE]: Update branch via rebase}} *)

type t = Types.pull_request_branch_update_method

let to_string : t -> string = function
  | `MERGE -> "MERGE"
  | `REBASE -> "REBASE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MERGE" -> `MERGE
  | "REBASE" -> `REBASE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestBranchUpdateMethod" ~dec:of_string
         ~enc:to_string Jsont.string))
