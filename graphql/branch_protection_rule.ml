(** The object type [BranchProtectionRule].

A branch protection rule. *)

open Graphql_select

type t = Types.branch_protection_rule

(** Can this branch be deleted. *)
let allows_deletions : (bool, t) Selection.t =
  Field.scalar "allowsDeletions" "Boolean" Field.(non_null named) Jsont.bool

(** Are force pushes allowed on this branch. *)
let allows_force_pushes : (bool, t) Selection.t =
  Field.scalar "allowsForcePushes" "Boolean" Field.(non_null named) Jsont.bool

(** Is branch creation a protected operation. *)
let blocks_creations : (bool, t) Selection.t =
  Field.scalar "blocksCreations" "Boolean" Field.(non_null named) Jsont.bool

(** A list of conflicts matching branches protection rule and other branch protection rules

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let branch_protection_rule_conflicts ?after ?before ?first ?last
    (sel : ('a, Types.branch_protection_rule_conflict_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "branchProtectionRuleConflicts"
    "BranchProtectionRuleConflictConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of actors able to force push for this branch protection rule.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let bypass_force_push_allowances ?after ?before ?first ?last
    (sel : ('a, Types.bypass_force_push_allowance_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "bypassForcePushAllowances" "BypassForcePushAllowanceConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of actors able to bypass PRs for this branch protection rule.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let bypass_pull_request_allowances ?after ?before ?first ?last
    (sel : ('a, Types.bypass_pull_request_allowance_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "bypassPullRequestAllowances" "BypassPullRequestAllowanceConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The actor who created this branch protection rule. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** Will new commits pushed to matching branches dismiss pull request review approvals. *)
let dismisses_stale_reviews : (bool, t) Selection.t =
  Field.scalar "dismissesStaleReviews" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The Node ID of the BranchProtectionRule object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Can admins override branch protection. *)
let is_admin_enforced : (bool, t) Selection.t =
  Field.scalar "isAdminEnforced" "Boolean" Field.(non_null named) Jsont.bool

(** Whether users can pull changes from upstream when the branch is locked. Set to [true] to allow fork syncing. Set to [false] to prevent fork syncing. *)
let lock_allows_fetch_and_merge : (bool, t) Selection.t =
  Field.scalar "lockAllowsFetchAndMerge" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether to set the branch as read-only. If this is true, users will not be able to push to the branch. *)
let lock_branch : (bool, t) Selection.t =
  Field.scalar "lockBranch" "Boolean" Field.(non_null named) Jsont.bool

(** Repository refs that are protected by this rule

{ul
 {- [query]: Filters refs with query on name}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let matching_refs ?query ?after ?before ?first ?last
    (sel : ('a, Types.ref_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "matchingRefs" "RefConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the protection rule pattern. *)
let pattern : (string, t) Selection.t =
  Field.scalar "pattern" "String" Field.(non_null named) Jsont.string

(** A list push allowances for this branch protection rule.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let push_allowances ?after ?before ?first ?last
    (sel : ('a, Types.push_allowance_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pushAllowances" "PushAllowanceConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The repository associated with this branch protection rule. *)
let repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named sel

(** Whether the most recent push must be approved by someone other than the person who pushed it *)
let require_last_push_approval : (bool, t) Selection.t =
  Field.scalar "requireLastPushApproval" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Number of approving reviews required to update matching branches. *)
let required_approving_review_count : (int option, t) Selection.t =
  Field.scalar "requiredApprovingReviewCount" "Int" Field.named Scalar.small_int

(** List of required deployment environments that must be deployed successfully to update matching branches *)
let required_deployment_environments :
    (string option list option, t) Selection.t =
  Field.scalar "requiredDeploymentEnvironments" "String"
    Field.(list named)
    Jsont.string

(** List of required status check contexts that must pass for commits to be accepted to matching branches. *)
let required_status_check_contexts : (string option list option, t) Selection.t
    =
  Field.scalar "requiredStatusCheckContexts" "String"
    Field.(list named)
    Jsont.string

(** List of required status checks that must pass for commits to be accepted to matching branches. *)
let required_status_checks
    (sel : ('a, Types.required_status_check_description) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "requiredStatusChecks" "RequiredStatusCheckDescription"
    Field.(list (non_null named))
    sel

(** Are approving reviews required to update matching branches. *)
let requires_approving_reviews : (bool, t) Selection.t =
  Field.scalar "requiresApprovingReviews" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are reviews from code owners required to update matching branches. *)
let requires_code_owner_reviews : (bool, t) Selection.t =
  Field.scalar "requiresCodeOwnerReviews" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are commits required to be signed. *)
let requires_commit_signatures : (bool, t) Selection.t =
  Field.scalar "requiresCommitSignatures" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are conversations required to be resolved before merging. *)
let requires_conversation_resolution : (bool, t) Selection.t =
  Field.scalar "requiresConversationResolution" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Does this branch require deployment to specific environments before merging *)
let requires_deployments : (bool, t) Selection.t =
  Field.scalar "requiresDeployments" "Boolean" Field.(non_null named) Jsont.bool

(** Are merge commits prohibited from being pushed to this branch. *)
let requires_linear_history : (bool, t) Selection.t =
  Field.scalar "requiresLinearHistory" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are status checks required to update matching branches. *)
let requires_status_checks : (bool, t) Selection.t =
  Field.scalar "requiresStatusChecks" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Are branches required to be up to date before merging. *)
let requires_strict_status_checks : (bool, t) Selection.t =
  Field.scalar "requiresStrictStatusChecks" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Is pushing to matching branches restricted. *)
let restricts_pushes : (bool, t) Selection.t =
  Field.scalar "restrictsPushes" "Boolean" Field.(non_null named) Jsont.bool

(** Is dismissal of pull request reviews restricted. *)
let restricts_review_dismissals : (bool, t) Selection.t =
  Field.scalar "restrictsReviewDismissals" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** A list review dismissal allowances for this branch protection rule.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let review_dismissal_allowances ?after ?before ?first ?last
    (sel : ('a, Types.review_dismissal_allowance_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "reviewDismissalAllowances" "ReviewDismissalAllowanceConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** [branch_protection_rule_conflicts] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let branch_protection_rule_conflicts_paged ?after ?first
    (sel : ('a, Types.branch_protection_rule_conflict) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"BranchProtectionRule"
    (fun after ->
      branch_protection_rule_conflicts ?after ?first (Connection.page sel))
    after

(** [bypass_force_push_allowances] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let bypass_force_push_allowances_paged ?after ?first
    (sel : ('a, Types.bypass_force_push_allowance) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"BranchProtectionRule"
    (fun after ->
      bypass_force_push_allowances ?after ?first (Connection.page sel))
    after

(** [bypass_pull_request_allowances] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let bypass_pull_request_allowances_paged ?after ?first
    (sel : ('a, Types.bypass_pull_request_allowance) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"BranchProtectionRule"
    (fun after ->
      bypass_pull_request_allowances ?after ?first (Connection.page sel))
    after

(** [matching_refs] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: Filters refs with query on name}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let matching_refs_paged ?query ?after ?first
    (sel : ('a, Types.ref_2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"BranchProtectionRule"
    (fun after -> matching_refs ?query ?after ?first (Connection.page sel))
    after

(** [push_allowances] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let push_allowances_paged ?after ?first
    (sel : ('a, Types.push_allowance) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"BranchProtectionRule"
    (fun after -> push_allowances ?after ?first (Connection.page sel))
    after

(** [review_dismissal_allowances] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let review_dismissal_allowances_paged ?after ?first
    (sel : ('a, Types.review_dismissal_allowance) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"BranchProtectionRule"
    (fun after ->
      review_dismissal_allowances ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [BranchProtectionRule] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"BranchProtectionRule" sel ids
