(** The input object [DraftPullRequestReviewThread].

Specifies a review comment thread to be left with a Pull Request Review. *)

open Graphql_select

type t = Types.draft_pull_request_review_thread

(** [make ()] is the input object with the fields given.

{ul
 {- [path]: Path to the file being commented on. Required if not using positioning.}
 {- [line]: The line of the blob to which the thread refers. The end of the line range for multi-line comments. Required if not using positioning.}
 {- [side]: The side of the diff on which the line resides. For multi-line comments, this is the side for the end of the line range.}
 {- [start_line]: The first line of the range to which the comment refers.}
 {- [start_side]: The side of the diff on which the start line resides.}
 {- [body]: Body of the comment to leave.}} *)
let make ?path ?line ?side ?start_line ?start_side ~body () : t =
  Input.make
    [
      Input.opt "path" Jsont.string path;
      Input.opt "line" Scalar.small_int line;
      Input.opt "side" Diff_side.jsont side;
      Input.opt "startLine" Scalar.small_int start_line;
      Input.opt "startSide" Diff_side.jsont start_side;
      Input.field "body" Jsont.string body;
    ]

(** [clear_path t] is [t] with [path] set to [null]. *)
let clear_path (t : t) : t = Input.clear "path" t

(** [clear_line t] is [t] with [line] set to [null]. *)
let clear_line (t : t) : t = Input.clear "line" t

(** [clear_side t] is [t] with [side] set to [null]. *)
let clear_side (t : t) : t = Input.clear "side" t

(** [clear_start_line t] is [t] with [startLine] set to [null]. *)
let clear_start_line (t : t) : t = Input.clear "startLine" t

(** [clear_start_side t] is [t] with [startSide] set to [null]. *)
let clear_start_side (t : t) : t = Input.clear "startSide" t
