(** The enum [SquashMergeCommitTitle].

The possible default commit titles for squash merges.

{ul
 {- [`PR_TITLE]: Default to the pull request's title.}
 {- [`COMMIT_OR_PR_TITLE]: Default to the commit's title (if only one commit) or the pull request's title (when more than one commit).}} *)

type t = Types.squash_merge_commit_title

let to_string : t -> string = function
  | `PR_TITLE -> "PR_TITLE"
  | `COMMIT_OR_PR_TITLE -> "COMMIT_OR_PR_TITLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PR_TITLE" -> `PR_TITLE
  | "COMMIT_OR_PR_TITLE" -> `COMMIT_OR_PR_TITLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SquashMergeCommitTitle" ~dec:of_string ~enc:to_string
         Jsont.string))
