(** The object type [RefUpdateRule].

Branch protection rules that are enforced on the viewer. *)

open Graphql_select

type t = Types.ref_update_rule

(** Can this branch be deleted. *)
let allows_deletions : (bool, t) Selection.t =
  Field.scalar "allowsDeletions" "Boolean" Field.(non_null named) Jsont.bool

(** Are force pushes allowed on this branch. *)
let allows_force_pushes : (bool, t) Selection.t =
  Field.scalar "allowsForcePushes" "Boolean" Field.(non_null named) Jsont.bool

(** Can matching branches be created. *)
let blocks_creations : (bool, t) Selection.t =
  Field.scalar "blocksCreations" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the protection rule pattern. *)
let pattern : (string, t) Selection.t =
  Field.scalar "pattern" "String" Field.(non_null named) Jsont.string

(** Number of approving reviews required to update matching branches. *)
let required_approving_review_count : (int option, t) Selection.t =
  Field.scalar "requiredApprovingReviewCount" "Int" Field.named Scalar.small_int

(** List of required status check contexts that must pass for commits to be accepted to matching branches. *)
let required_status_check_contexts : (string option list option, t) Selection.t
    =
  Field.scalar "requiredStatusCheckContexts" "String"
    Field.(list named)
    Jsont.string

(** Are reviews from code owners required to update matching branches. *)
let requires_code_owner_reviews : (bool, t) Selection.t =
  Field.scalar "requiresCodeOwnerReviews" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are conversations required to be resolved before merging. *)
let requires_conversation_resolution : (bool, t) Selection.t =
  Field.scalar "requiresConversationResolution" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are merge commits prohibited from being pushed to this branch. *)
let requires_linear_history : (bool, t) Selection.t =
  Field.scalar "requiresLinearHistory" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are commits required to be signed. *)
let requires_signatures : (bool, t) Selection.t =
  Field.scalar "requiresSignatures" "Boolean" Field.(non_null named) Jsont.bool

(** Is the viewer allowed to dismiss reviews. *)
let viewer_allowed_to_dismiss_reviews : (bool, t) Selection.t =
  Field.scalar "viewerAllowedToDismissReviews" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Can the viewer push to the branch *)
let viewer_can_push : (bool, t) Selection.t =
  Field.scalar "viewerCanPush" "Boolean" Field.(non_null named) Jsont.bool
