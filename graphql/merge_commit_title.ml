(** The enum [MergeCommitTitle].

The possible default commit titles for merges.

{ul
 {- [`PR_TITLE]: Default to the pull request's title.}
 {- [`MERGE_MESSAGE]: Default to the classic title for a merge message (e.g., Merge pull request #123 from branch-name).}} *)

type t = Types.merge_commit_title

let to_string : t -> string = function
  | `PR_TITLE -> "PR_TITLE"
  | `MERGE_MESSAGE -> "MERGE_MESSAGE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PR_TITLE" -> `PR_TITLE
  | "MERGE_MESSAGE" -> `MERGE_MESSAGE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MergeCommitTitle" ~dec:of_string ~enc:to_string
         Jsont.string))
