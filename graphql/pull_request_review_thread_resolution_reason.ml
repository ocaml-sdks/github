(** The enum [PullRequestReviewThreadResolutionReason].

The possible reasons a pull request review thread was resolved.

{ul
 {- [`ADDRESSED]: The review comment was addressed.}
 {- [`WONT_FIX]: The review comment will not be addressed.}
 {- [`INVALID]: The review comment is invalid.}} *)

type t = Types.pull_request_review_thread_resolution_reason

let to_string : t -> string = function
  | `ADDRESSED -> "ADDRESSED"
  | `WONT_FIX -> "WONT_FIX"
  | `INVALID -> "INVALID"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ADDRESSED" -> `ADDRESSED
  | "WONT_FIX" -> `WONT_FIX
  | "INVALID" -> `INVALID
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestReviewThreadResolutionReason" ~dec:of_string
         ~enc:to_string Jsont.string))
