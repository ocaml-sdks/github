(** The enum [PullRequestReviewEvent].

The possible events to perform on a pull request review.

{ul
 {- [`COMMENT]: Submit general feedback without explicit approval.}
 {- [`APPROVE]: Submit feedback and approve merging these changes.}
 {- [`REQUEST_CHANGES]: Submit feedback that must be addressed before merging.}
 {- [`DISMISS]: Dismiss review so it now longer effects merging.}} *)

type t = Types.pull_request_review_event

let to_string : t -> string = function
  | `COMMENT -> "COMMENT"
  | `APPROVE -> "APPROVE"
  | `REQUEST_CHANGES -> "REQUEST_CHANGES"
  | `DISMISS -> "DISMISS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "COMMENT" -> `COMMENT
  | "APPROVE" -> `APPROVE
  | "REQUEST_CHANGES" -> `REQUEST_CHANGES
  | "DISMISS" -> `DISMISS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestReviewEvent" ~dec:of_string ~enc:to_string
         Jsont.string))
