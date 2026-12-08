(** The enum [PullRequestReviewCommentState].

The possible states of a pull request review comment.

{ul
 {- [`PENDING]: A comment that is part of a pending review}
 {- [`SUBMITTED]: A comment that is part of a submitted review}} *)

type t = Types.pull_request_review_comment_state

let to_string : t -> string = function
  | `PENDING -> "PENDING"
  | `SUBMITTED -> "SUBMITTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PENDING" -> `PENDING
  | "SUBMITTED" -> `SUBMITTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestReviewCommentState" ~dec:of_string
         ~enc:to_string Jsont.string))
