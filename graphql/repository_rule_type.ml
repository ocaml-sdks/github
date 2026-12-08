(** The enum [RepositoryRuleType].

The rule types supported in rulesets

{ul
 {- [`CREATION]: Only allow users with bypass permission to create matching refs.}
 {- [`UPDATE]: Only allow users with bypass permission to update matching refs.}
 {- [`DELETION]: Only allow users with bypass permissions to delete matching refs.}
 {- [`REQUIRED_LINEAR_HISTORY]: Prevent merge commits from being pushed to matching refs.}
 {- [`MERGE_QUEUE]: Merges must be performed via a merge queue.}
 {- [`REQUIRED_REVIEW_THREAD_RESOLUTION]: When enabled, all conversations on code must be resolved before a pull request can be merged into a branch that matches this rule.}
 {- [`REQUIRED_DEPLOYMENTS]: Choose which environments must be successfully deployed to before refs can be pushed into a ref that matches this rule.}
 {- [`REQUIRED_SIGNATURES]: Commits pushed to matching refs must have verified signatures.}
 {- [`PULL_REQUEST]: Require all commits be made to a non-target branch and submitted via a pull request before they can be merged.}
 {- [`REQUIRED_STATUS_CHECKS]: Choose which status checks must pass before the ref is updated. When enabled, commits must first be pushed to another ref where the checks pass.}
 {- [`REQUIRED_WORKFLOW_STATUS_CHECKS]: Require all commits be made to a non-target branch and submitted via a pull request and required workflow checks to pass before they can be merged.}
 {- [`NON_FAST_FORWARD]: Prevent users with push access from force pushing to refs.}
 {- [`AUTHORIZATION]: Authorization}
 {- [`TAG]: Tag}
 {- [`MERGE_QUEUE_LOCKED_REF]: Merge queue locked ref}
 {- [`LOCK_BRANCH]: Branch is read-only. Users cannot push to the branch.}
 {- [`MAX_REF_UPDATES]: Max ref updates}
 {- [`COMMIT_MESSAGE_PATTERN]: Commit message pattern}
 {- [`COMMIT_AUTHOR_EMAIL_PATTERN]: Commit author email pattern}
 {- [`COMMITTER_EMAIL_PATTERN]: Committer email pattern}
 {- [`BRANCH_NAME_PATTERN]: Branch name pattern}
 {- [`TAG_NAME_PATTERN]: Tag name pattern}
 {- [`WORKFLOWS]: Require all changes made to a targeted branch to pass the specified workflows before they can be merged.}
 {- [`WORKFLOW_UPDATES]: Workflow files cannot be modified.}
 {- [`CODE_SCANNING]: Choose which tools must provide code scanning results before the reference is updated. When configured, code scanning must be enabled and have results for both the commit and the reference being updated.}
 {- [`CODE_QUALITY]: Choose which severity levels of code quality results should block pull request merges. When configured, a code quality analysis must be done on the pull request before the changes can be merged.}
 {- [`CODE_COVERAGE]: Enforce minimum line coverage thresholds on pull requests. This rule evaluates uploaded coverage data but does not wait for coverage uploads. To ensure coverage is evaluated before merging, make each status check associated with a coverage upload a required status check.}
 {- [`COPILOT_CODE_REVIEW]: Request Copilot code review for new pull requests automatically if the author has access to Copilot code review and AI credits.}
 {- [`LICENSE_COMPLIANCE_SCANNING]: Enforce any added or changed dependencies to comply with the organization's license policy.}
 {- [`FILE_PATH_RESTRICTION]: Prevent commits that include changes in specified file and folder paths from being pushed to the commit graph. This includes absolute paths that contain file names.}
 {- [`MAX_FILE_PATH_LENGTH]: Prevent commits that include file paths that exceed the specified character limit from being pushed to the commit graph.}
 {- [`FILE_EXTENSION_RESTRICTION]: Prevent commits that include files with specified file extensions from being pushed to the commit graph.}
 {- [`MAX_FILE_SIZE]: Prevent commits with individual files that exceed the specified limit from being pushed to the commit graph.}
 {- [`SECRET_SCANNING]: Secret scanning}
 {- [`UNKNOWN]: The rule type is unavailable in the current schema. This value cannot be used to create or update a rule.}} *)

type t = Types.repository_rule_type

let to_string : t -> string = function
  | `CREATION -> "CREATION"
  | `UPDATE -> "UPDATE"
  | `DELETION -> "DELETION"
  | `REQUIRED_LINEAR_HISTORY -> "REQUIRED_LINEAR_HISTORY"
  | `MERGE_QUEUE -> "MERGE_QUEUE"
  | `REQUIRED_REVIEW_THREAD_RESOLUTION -> "REQUIRED_REVIEW_THREAD_RESOLUTION"
  | `REQUIRED_DEPLOYMENTS -> "REQUIRED_DEPLOYMENTS"
  | `REQUIRED_SIGNATURES -> "REQUIRED_SIGNATURES"
  | `PULL_REQUEST -> "PULL_REQUEST"
  | `REQUIRED_STATUS_CHECKS -> "REQUIRED_STATUS_CHECKS"
  | `REQUIRED_WORKFLOW_STATUS_CHECKS -> "REQUIRED_WORKFLOW_STATUS_CHECKS"
  | `NON_FAST_FORWARD -> "NON_FAST_FORWARD"
  | `AUTHORIZATION -> "AUTHORIZATION"
  | `TAG -> "TAG"
  | `MERGE_QUEUE_LOCKED_REF -> "MERGE_QUEUE_LOCKED_REF"
  | `LOCK_BRANCH -> "LOCK_BRANCH"
  | `MAX_REF_UPDATES -> "MAX_REF_UPDATES"
  | `COMMIT_MESSAGE_PATTERN -> "COMMIT_MESSAGE_PATTERN"
  | `COMMIT_AUTHOR_EMAIL_PATTERN -> "COMMIT_AUTHOR_EMAIL_PATTERN"
  | `COMMITTER_EMAIL_PATTERN -> "COMMITTER_EMAIL_PATTERN"
  | `BRANCH_NAME_PATTERN -> "BRANCH_NAME_PATTERN"
  | `TAG_NAME_PATTERN -> "TAG_NAME_PATTERN"
  | `WORKFLOWS -> "WORKFLOWS"
  | `WORKFLOW_UPDATES -> "WORKFLOW_UPDATES"
  | `CODE_SCANNING -> "CODE_SCANNING"
  | `CODE_QUALITY -> "CODE_QUALITY"
  | `CODE_COVERAGE -> "CODE_COVERAGE"
  | `COPILOT_CODE_REVIEW -> "COPILOT_CODE_REVIEW"
  | `LICENSE_COMPLIANCE_SCANNING -> "LICENSE_COMPLIANCE_SCANNING"
  | `FILE_PATH_RESTRICTION -> "FILE_PATH_RESTRICTION"
  | `MAX_FILE_PATH_LENGTH -> "MAX_FILE_PATH_LENGTH"
  | `FILE_EXTENSION_RESTRICTION -> "FILE_EXTENSION_RESTRICTION"
  | `MAX_FILE_SIZE -> "MAX_FILE_SIZE"
  | `SECRET_SCANNING -> "SECRET_SCANNING"
  | `UNKNOWN -> "UNKNOWN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATION" -> `CREATION
  | "UPDATE" -> `UPDATE
  | "DELETION" -> `DELETION
  | "REQUIRED_LINEAR_HISTORY" -> `REQUIRED_LINEAR_HISTORY
  | "MERGE_QUEUE" -> `MERGE_QUEUE
  | "REQUIRED_REVIEW_THREAD_RESOLUTION" -> `REQUIRED_REVIEW_THREAD_RESOLUTION
  | "REQUIRED_DEPLOYMENTS" -> `REQUIRED_DEPLOYMENTS
  | "REQUIRED_SIGNATURES" -> `REQUIRED_SIGNATURES
  | "PULL_REQUEST" -> `PULL_REQUEST
  | "REQUIRED_STATUS_CHECKS" -> `REQUIRED_STATUS_CHECKS
  | "REQUIRED_WORKFLOW_STATUS_CHECKS" -> `REQUIRED_WORKFLOW_STATUS_CHECKS
  | "NON_FAST_FORWARD" -> `NON_FAST_FORWARD
  | "AUTHORIZATION" -> `AUTHORIZATION
  | "TAG" -> `TAG
  | "MERGE_QUEUE_LOCKED_REF" -> `MERGE_QUEUE_LOCKED_REF
  | "LOCK_BRANCH" -> `LOCK_BRANCH
  | "MAX_REF_UPDATES" -> `MAX_REF_UPDATES
  | "COMMIT_MESSAGE_PATTERN" -> `COMMIT_MESSAGE_PATTERN
  | "COMMIT_AUTHOR_EMAIL_PATTERN" -> `COMMIT_AUTHOR_EMAIL_PATTERN
  | "COMMITTER_EMAIL_PATTERN" -> `COMMITTER_EMAIL_PATTERN
  | "BRANCH_NAME_PATTERN" -> `BRANCH_NAME_PATTERN
  | "TAG_NAME_PATTERN" -> `TAG_NAME_PATTERN
  | "WORKFLOWS" -> `WORKFLOWS
  | "WORKFLOW_UPDATES" -> `WORKFLOW_UPDATES
  | "CODE_SCANNING" -> `CODE_SCANNING
  | "CODE_QUALITY" -> `CODE_QUALITY
  | "CODE_COVERAGE" -> `CODE_COVERAGE
  | "COPILOT_CODE_REVIEW" -> `COPILOT_CODE_REVIEW
  | "LICENSE_COMPLIANCE_SCANNING" -> `LICENSE_COMPLIANCE_SCANNING
  | "FILE_PATH_RESTRICTION" -> `FILE_PATH_RESTRICTION
  | "MAX_FILE_PATH_LENGTH" -> `MAX_FILE_PATH_LENGTH
  | "FILE_EXTENSION_RESTRICTION" -> `FILE_EXTENSION_RESTRICTION
  | "MAX_FILE_SIZE" -> `MAX_FILE_SIZE
  | "SECRET_SCANNING" -> `SECRET_SCANNING
  | "UNKNOWN" -> `UNKNOWN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryRuleType" ~dec:of_string ~enc:to_string
         Jsont.string))
