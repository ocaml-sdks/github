(** The enum [PullRequestReviewState].

The possible states of a pull request review.

{ul
 {- [`PENDING]: A review that has not yet been submitted.}
 {- [`COMMENTED]: An informational review.}
 {- [`APPROVED]: A review allowing the pull request to merge.}
 {- [`CHANGES_REQUESTED]: A review blocking the pull request from merging.}
 {- [`DISMISSED]: A review that has been dismissed.}} *)

type t = Types.pull_request_review_state

let to_string : t -> string = function
  | `PENDING -> "PENDING"
  | `COMMENTED -> "COMMENTED"
  | `APPROVED -> "APPROVED"
  | `CHANGES_REQUESTED -> "CHANGES_REQUESTED"
  | `DISMISSED -> "DISMISSED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PENDING" -> `PENDING
  | "COMMENTED" -> `COMMENTED
  | "APPROVED" -> `APPROVED
  | "CHANGES_REQUESTED" -> `CHANGES_REQUESTED
  | "DISMISSED" -> `DISMISSED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestReviewState" ~dec:of_string ~enc:to_string
         Jsont.string))
