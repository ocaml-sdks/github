(** The object type [RepositoryPlanFeatures].

Information about the availability of features and limits for a repository based on its billing plan. *)

open Graphql_select

type t = Types.repository_plan_features

(** Whether reviews can be automatically requested and enforced with a CODEOWNERS file *)
let codeowners : (bool, t) Selection.t =
  Field.scalar "codeowners" "Boolean" Field.(non_null named) Jsont.bool

(** Whether pull requests can be created as or converted to draft *)
let draft_pull_requests : (bool, t) Selection.t =
  Field.scalar "draftPullRequests" "Boolean" Field.(non_null named) Jsont.bool

(** Maximum number of users that can be assigned to an issue or pull request *)
let maximum_assignees : (int, t) Selection.t =
  Field.scalar "maximumAssignees" "Int" Field.(non_null named) Scalar.small_int

(** Maximum number of manually-requested reviews on a pull request *)
let maximum_manual_review_requests : (int, t) Selection.t =
  Field.scalar "maximumManualReviewRequests" "Int"
    Field.(non_null named)
    Scalar.small_int

(** Whether teams can be requested to review pull requests *)
let team_review_requests : (bool, t) Selection.t =
  Field.scalar "teamReviewRequests" "Boolean" Field.(non_null named) Jsont.bool
