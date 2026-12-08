(** The enum [SquashMergeCommitMessage].

The possible default commit messages for squash merges.

{ul
 {- [`PR_BODY]: Default to the pull request's body.}
 {- [`COMMIT_MESSAGES]: Default to the branch's commit messages.}
 {- [`BLANK]: Default to a blank commit message.}} *)

type t = Types.squash_merge_commit_message

let to_string : t -> string = function
  | `PR_BODY -> "PR_BODY"
  | `COMMIT_MESSAGES -> "COMMIT_MESSAGES"
  | `BLANK -> "BLANK"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PR_BODY" -> `PR_BODY
  | "COMMIT_MESSAGES" -> `COMMIT_MESSAGES
  | "BLANK" -> `BLANK
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SquashMergeCommitMessage" ~dec:of_string ~enc:to_string
         Jsont.string))
