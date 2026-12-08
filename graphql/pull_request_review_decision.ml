(** The enum [PullRequestReviewDecision].

The review status of a pull request.

{ul
 {- [`CHANGES_REQUESTED]: Changes have been requested on the pull request.}
 {- [`APPROVED]: The pull request has received an approving review.}
 {- [`REVIEW_REQUIRED]: A review is required before the pull request can be merged.}} *)

type t = Types.pull_request_review_decision

let to_string : t -> string = function
  | `CHANGES_REQUESTED -> "CHANGES_REQUESTED"
  | `APPROVED -> "APPROVED"
  | `REVIEW_REQUIRED -> "REVIEW_REQUIRED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CHANGES_REQUESTED" -> `CHANGES_REQUESTED
  | "APPROVED" -> `APPROVED
  | "REVIEW_REQUIRED" -> `REVIEW_REQUIRED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestReviewDecision" ~dec:of_string ~enc:to_string
         Jsont.string))
