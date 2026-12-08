(** The input object [CopilotCodeReviewParametersInput].

Request Copilot code review for new pull requests automatically if the author has access to Copilot code review and AI credits. *)

open Graphql_select

type t = Types.copilot_code_review_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [review_draft_pull_requests]: Copilot automatically reviews draft pull requests before they are marked as ready for review.}
 {- [review_on_push]: Copilot automatically reviews each new push to the pull request.}} *)
let make ?review_draft_pull_requests ?review_on_push () : t =
  Input.make
    [
      Input.opt "reviewDraftPullRequests" Jsont.bool review_draft_pull_requests;
      Input.opt "reviewOnPush" Jsont.bool review_on_push;
    ]

(** [clear_review_draft_pull_requests t] is [t] with [reviewDraftPullRequests] set to [null]. *)
let clear_review_draft_pull_requests (t : t) : t =
  Input.clear "reviewDraftPullRequests" t

(** [clear_review_on_push t] is [t] with [reviewOnPush] set to [null]. *)
let clear_review_on_push (t : t) : t = Input.clear "reviewOnPush" t
