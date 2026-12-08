(** The input object [PullRequestParametersInput].

Require all commits be made to a non-target branch and submitted via a pull request before they can be merged. *)

open Graphql_select

type t = Types.pull_request_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [allowed_merge_methods]: Array of allowed merge methods. Allowed values include [merge], [squash], and [rebase]. At least one option must be enabled.}
 {- [dismiss_stale_reviews_on_push]: New, reviewable commits pushed will dismiss previous pull request review approvals.}
 {- [dismissal_restriction]: Specify people, teams, or apps allowed to dismiss pull request reviews.}
 {- [require_code_owner_review]: Require an approving review in pull requests that modify files that have a designated code owner.}
 {- [require_extra_approval_for_unattributed_changes]: When Copilot opens a pull request without a human collaborator, require one more approving review if a non-zero approval count is required.}
 {- [require_last_push_approval]: Whether the most recent reviewable push must be approved by someone other than the person who pushed it.}
 {- [required_approving_review_count]: The number of approving reviews that are required before a pull request can be merged.}
 {- [required_review_thread_resolution]: All conversations on code must be resolved before a pull request can be merged.}
 {- [required_reviewers]: A collection of reviewers and associated file patterns. Each reviewer has a list of file patterns which determine the files that reviewer is required to review.}} *)
let make ?allowed_merge_methods ~dismiss_stale_reviews_on_push
    ?dismissal_restriction ~require_code_owner_review
    ?require_extra_approval_for_unattributed_changes ~require_last_push_approval
    ~required_approving_review_count ~required_review_thread_resolution
    ?required_reviewers () : t =
  Input.make
    [
      Input.opt "allowedMergeMethods"
        (Jsont.list Pull_request_allowed_merge_methods.jsont)
        allowed_merge_methods;
      Input.field "dismissStaleReviewsOnPush" Jsont.bool
        dismiss_stale_reviews_on_push;
      Input.opt "dismissalRestriction" Input.jsont
        (dismissal_restriction : Types.dismissal_restriction_input option);
      Input.field "requireCodeOwnerReview" Jsont.bool require_code_owner_review;
      Input.opt "requireExtraApprovalForUnattributedChanges" Jsont.bool
        require_extra_approval_for_unattributed_changes;
      Input.field "requireLastPushApproval" Jsont.bool
        require_last_push_approval;
      Input.field "requiredApprovingReviewCount" Scalar.small_int
        required_approving_review_count;
      Input.field "requiredReviewThreadResolution" Jsont.bool
        required_review_thread_resolution;
      Input.opt "requiredReviewers" (Jsont.list Input.jsont)
        (required_reviewers
          : Types.required_reviewer_configuration_input list option);
    ]

(** [clear_allowed_merge_methods t] is [t] with [allowedMergeMethods] set to [null]. *)
let clear_allowed_merge_methods (t : t) : t =
  Input.clear "allowedMergeMethods" t

(** [clear_dismissal_restriction t] is [t] with [dismissalRestriction] set to [null]. *)
let clear_dismissal_restriction (t : t) : t =
  Input.clear "dismissalRestriction" t

(** [clear_require_extra_approval_for_unattributed_changes t] is [t] with [requireExtraApprovalForUnattributedChanges] set to [null]. *)
let clear_require_extra_approval_for_unattributed_changes (t : t) : t =
  Input.clear "requireExtraApprovalForUnattributedChanges" t

(** [clear_required_reviewers t] is [t] with [requiredReviewers] set to [null]. *)
let clear_required_reviewers (t : t) : t = Input.clear "requiredReviewers" t
