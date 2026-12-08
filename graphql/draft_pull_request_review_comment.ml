(** The input object [DraftPullRequestReviewComment].

Specifies a review comment to be left with a Pull Request Review. *)

open Graphql_select

type t = Types.draft_pull_request_review_comment

(** [make ()] is the input object with the fields given.

{ul
 {- [path]: Path to the file being commented on.}
 {- [position]: Position in the file to leave a comment on.}
 {- [body]: Body of the comment to leave.}} *)
let make ~path ~position ~body () : t =
  Input.make
    [
      Input.field "path" Jsont.string path;
      Input.field "position" Scalar.small_int position;
      Input.field "body" Jsont.string body;
    ]
