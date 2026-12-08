(** The enum [MergeCommitMessage].

The possible default commit messages for merges.

{ul
 {- [`PR_TITLE]: Default to the pull request's title.}
 {- [`PR_BODY]: Default to the pull request's body.}
 {- [`BLANK]: Default to a blank commit message.}} *)

type t = Types.merge_commit_message

let to_string : t -> string = function
  | `PR_TITLE -> "PR_TITLE"
  | `PR_BODY -> "PR_BODY"
  | `BLANK -> "BLANK"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PR_TITLE" -> `PR_TITLE
  | "PR_BODY" -> `PR_BODY
  | "BLANK" -> `BLANK
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MergeCommitMessage" ~dec:of_string ~enc:to_string
         Jsont.string))
