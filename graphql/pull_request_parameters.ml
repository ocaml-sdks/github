(** The object type [PullRequestParameters].

Require all commits be made to a non-target branch and submitted via a pull request before they can be merged. *)

open Graphql_select

type t = Types.pull_request_parameters

(** Array of allowed merge methods. Allowed values include [merge], [squash], and [rebase]. At least one option must be enabled. *)
let allowed_merge_methods :
    (Types.pull_request_allowed_merge_methods list option, t) Selection.t =
  Field.scalar "allowedMergeMethods" "PullRequestAllowedMergeMethods"
    Field.(list (non_null named))
    Pull_request_allowed_merge_methods.jsont

(** New, reviewable commits pushed will dismiss previous pull request review approvals. *)
let dismiss_stale_reviews_on_push : (bool, t) Selection.t =
  Field.scalar "dismissStaleReviewsOnPush" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Specify people, teams, or apps allowed to dismiss pull request reviews. *)
let dismissal_restriction (sel : ('a, Types.dismissal_restriction) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "dismissalRestriction" "DismissalRestriction" Field.named sel

(** Require an approving review in pull requests that modify files that have a designated code owner. *)
let require_code_owner_review : (bool, t) Selection.t =
  Field.scalar "requireCodeOwnerReview" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** When Copilot opens a pull request without a human collaborator, require one more approving review if a non-zero approval count is required. *)
let require_extra_approval_for_unattributed_changes : (bool, t) Selection.t =
  Field.scalar "requireExtraApprovalForUnattributedChanges" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether the most recent reviewable push must be approved by someone other than the person who pushed it. *)
let require_last_push_approval : (bool, t) Selection.t =
  Field.scalar "requireLastPushApproval" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The number of approving reviews that are required before a pull request can be merged. *)
let required_approving_review_count : (int, t) Selection.t =
  Field.scalar "requiredApprovingReviewCount" "Int"
    Field.(non_null named)
    Scalar.small_int

(** All conversations on code must be resolved before a pull request can be merged. *)
let required_review_thread_resolution : (bool, t) Selection.t =
  Field.scalar "requiredReviewThreadResolution" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** A collection of reviewers and associated file patterns. Each reviewer has a list of file patterns which determine the files that reviewer is required to review. *)
let required_reviewers
    (sel : ('a, Types.required_reviewer_configuration) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "requiredReviewers" "RequiredReviewerConfiguration"
    Field.(list (non_null named))
    sel
