(** The enum [PullRequestReviewThreadSubjectType].

The possible subject types of a pull request review comment.

{ul
 {- [`LINE]: A comment that has been made against the line of a pull request}
 {- [`FILE]: A comment that has been made against the file of a pull request}} *)

type t = Types.pull_request_review_thread_subject_type

let to_string : t -> string = function
  | `LINE -> "LINE"
  | `FILE -> "FILE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LINE" -> `LINE
  | "FILE" -> `FILE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PullRequestReviewThreadSubjectType" ~dec:of_string
         ~enc:to_string Jsont.string))
