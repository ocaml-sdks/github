(** The union [RuleParameters].

Types which can be parameters for [RepositoryRule] objects. *)

open Graphql_select

type t = Types.rule_parameters

(** [on_branch_name_pattern_parameters sel] is [sel] on the objects of type [BranchNamePatternParameters], and [None] on the others. *)
let on_branch_name_pattern_parameters
    (sel : ('a, Types.branch_name_pattern_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BranchNamePatternParameters" [ "BranchNamePatternParameters" ] sel

(** [on_code_coverage_parameters sel] is [sel] on the objects of type [CodeCoverageParameters], and [None] on the others. *)
let on_code_coverage_parameters
    (sel : ('a, Types.code_coverage_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CodeCoverageParameters" [ "CodeCoverageParameters" ] sel

(** [on_code_quality_parameters sel] is [sel] on the objects of type [CodeQualityParameters], and [None] on the others. *)
let on_code_quality_parameters
    (sel : ('a, Types.code_quality_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CodeQualityParameters" [ "CodeQualityParameters" ] sel

(** [on_code_scanning_parameters sel] is [sel] on the objects of type [CodeScanningParameters], and [None] on the others. *)
let on_code_scanning_parameters
    (sel : ('a, Types.code_scanning_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CodeScanningParameters" [ "CodeScanningParameters" ] sel

(** [on_commit_author_email_pattern_parameters sel] is [sel] on the objects of type [CommitAuthorEmailPatternParameters], and [None] on the others. *)
let on_commit_author_email_pattern_parameters
    (sel : ('a, Types.commit_author_email_pattern_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitAuthorEmailPatternParameters"
    [ "CommitAuthorEmailPatternParameters" ]
    sel

(** [on_commit_message_pattern_parameters sel] is [sel] on the objects of type [CommitMessagePatternParameters], and [None] on the others. *)
let on_commit_message_pattern_parameters
    (sel : ('a, Types.commit_message_pattern_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitMessagePatternParameters"
    [ "CommitMessagePatternParameters" ]
    sel

(** [on_committer_email_pattern_parameters sel] is [sel] on the objects of type [CommitterEmailPatternParameters], and [None] on the others. *)
let on_committer_email_pattern_parameters
    (sel : ('a, Types.committer_email_pattern_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitterEmailPatternParameters"
    [ "CommitterEmailPatternParameters" ]
    sel

(** [on_copilot_code_review_parameters sel] is [sel] on the objects of type [CopilotCodeReviewParameters], and [None] on the others. *)
let on_copilot_code_review_parameters
    (sel : ('a, Types.copilot_code_review_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CopilotCodeReviewParameters" [ "CopilotCodeReviewParameters" ] sel

(** [on_file_extension_restriction_parameters sel] is [sel] on the objects of type [FileExtensionRestrictionParameters], and [None] on the others. *)
let on_file_extension_restriction_parameters
    (sel : ('a, Types.file_extension_restriction_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "FileExtensionRestrictionParameters"
    [ "FileExtensionRestrictionParameters" ]
    sel

(** [on_file_path_restriction_parameters sel] is [sel] on the objects of type [FilePathRestrictionParameters], and [None] on the others. *)
let on_file_path_restriction_parameters
    (sel : ('a, Types.file_path_restriction_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "FilePathRestrictionParameters"
    [ "FilePathRestrictionParameters" ]
    sel

(** [on_max_file_path_length_parameters sel] is [sel] on the objects of type [MaxFilePathLengthParameters], and [None] on the others. *)
let on_max_file_path_length_parameters
    (sel : ('a, Types.max_file_path_length_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MaxFilePathLengthParameters" [ "MaxFilePathLengthParameters" ] sel

(** [on_max_file_size_parameters sel] is [sel] on the objects of type [MaxFileSizeParameters], and [None] on the others. *)
let on_max_file_size_parameters
    (sel : ('a, Types.max_file_size_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MaxFileSizeParameters" [ "MaxFileSizeParameters" ] sel

(** [on_merge_queue_parameters sel] is [sel] on the objects of type [MergeQueueParameters], and [None] on the others. *)
let on_merge_queue_parameters
    (sel : ('a, Types.merge_queue_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MergeQueueParameters" [ "MergeQueueParameters" ] sel

(** [on_pull_request_parameters sel] is [sel] on the objects of type [PullRequestParameters], and [None] on the others. *)
let on_pull_request_parameters
    (sel : ('a, Types.pull_request_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestParameters" [ "PullRequestParameters" ] sel

(** [on_required_deployments_parameters sel] is [sel] on the objects of type [RequiredDeploymentsParameters], and [None] on the others. *)
let on_required_deployments_parameters
    (sel : ('a, Types.required_deployments_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RequiredDeploymentsParameters"
    [ "RequiredDeploymentsParameters" ]
    sel

(** [on_required_status_checks_parameters sel] is [sel] on the objects of type [RequiredStatusChecksParameters], and [None] on the others. *)
let on_required_status_checks_parameters
    (sel : ('a, Types.required_status_checks_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RequiredStatusChecksParameters"
    [ "RequiredStatusChecksParameters" ]
    sel

(** [on_tag_name_pattern_parameters sel] is [sel] on the objects of type [TagNamePatternParameters], and [None] on the others. *)
let on_tag_name_pattern_parameters
    (sel : ('a, Types.tag_name_pattern_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TagNamePatternParameters" [ "TagNamePatternParameters" ] sel

(** [on_update_parameters sel] is [sel] on the objects of type [UpdateParameters], and [None] on the others. *)
let on_update_parameters (sel : ('a, Types.update_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdateParameters" [ "UpdateParameters" ] sel

(** [on_workflows_parameters sel] is [sel] on the objects of type [WorkflowsParameters], and [None] on the others. *)
let on_workflows_parameters (sel : ('a, Types.workflows_parameters) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "WorkflowsParameters" [ "WorkflowsParameters" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(branch_name_pattern_parameters :
       ('a, Types.branch_name_pattern_parameters) Selection.t option)
    ?(code_coverage_parameters :
       ('a, Types.code_coverage_parameters) Selection.t option)
    ?(code_quality_parameters :
       ('a, Types.code_quality_parameters) Selection.t option)
    ?(code_scanning_parameters :
       ('a, Types.code_scanning_parameters) Selection.t option)
    ?(commit_author_email_pattern_parameters :
       ('a, Types.commit_author_email_pattern_parameters) Selection.t option)
    ?(commit_message_pattern_parameters :
       ('a, Types.commit_message_pattern_parameters) Selection.t option)
    ?(committer_email_pattern_parameters :
       ('a, Types.committer_email_pattern_parameters) Selection.t option)
    ?(copilot_code_review_parameters :
       ('a, Types.copilot_code_review_parameters) Selection.t option)
    ?(file_extension_restriction_parameters :
       ('a, Types.file_extension_restriction_parameters) Selection.t option)
    ?(file_path_restriction_parameters :
       ('a, Types.file_path_restriction_parameters) Selection.t option)
    ?(max_file_path_length_parameters :
       ('a, Types.max_file_path_length_parameters) Selection.t option)
    ?(max_file_size_parameters :
       ('a, Types.max_file_size_parameters) Selection.t option)
    ?(merge_queue_parameters :
       ('a, Types.merge_queue_parameters) Selection.t option)
    ?(pull_request_parameters :
       ('a, Types.pull_request_parameters) Selection.t option)
    ?(required_deployments_parameters :
       ('a, Types.required_deployments_parameters) Selection.t option)
    ?(required_status_checks_parameters :
       ('a, Types.required_status_checks_parameters) Selection.t option)
    ?(tag_name_pattern_parameters :
       ('a, Types.tag_name_pattern_parameters) Selection.t option)
    ?(update_parameters : ('a, Types.update_parameters) Selection.t option)
    ?(workflows_parameters :
       ('a, Types.workflows_parameters) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "BranchNamePatternParameters"
           [ "BranchNamePatternParameters" ])
        branch_name_pattern_parameters;
      Option.map
        (Field.case "CodeCoverageParameters" [ "CodeCoverageParameters" ])
        code_coverage_parameters;
      Option.map
        (Field.case "CodeQualityParameters" [ "CodeQualityParameters" ])
        code_quality_parameters;
      Option.map
        (Field.case "CodeScanningParameters" [ "CodeScanningParameters" ])
        code_scanning_parameters;
      Option.map
        (Field.case "CommitAuthorEmailPatternParameters"
           [ "CommitAuthorEmailPatternParameters" ])
        commit_author_email_pattern_parameters;
      Option.map
        (Field.case "CommitMessagePatternParameters"
           [ "CommitMessagePatternParameters" ])
        commit_message_pattern_parameters;
      Option.map
        (Field.case "CommitterEmailPatternParameters"
           [ "CommitterEmailPatternParameters" ])
        committer_email_pattern_parameters;
      Option.map
        (Field.case "CopilotCodeReviewParameters"
           [ "CopilotCodeReviewParameters" ])
        copilot_code_review_parameters;
      Option.map
        (Field.case "FileExtensionRestrictionParameters"
           [ "FileExtensionRestrictionParameters" ])
        file_extension_restriction_parameters;
      Option.map
        (Field.case "FilePathRestrictionParameters"
           [ "FilePathRestrictionParameters" ])
        file_path_restriction_parameters;
      Option.map
        (Field.case "MaxFilePathLengthParameters"
           [ "MaxFilePathLengthParameters" ])
        max_file_path_length_parameters;
      Option.map
        (Field.case "MaxFileSizeParameters" [ "MaxFileSizeParameters" ])
        max_file_size_parameters;
      Option.map
        (Field.case "MergeQueueParameters" [ "MergeQueueParameters" ])
        merge_queue_parameters;
      Option.map
        (Field.case "PullRequestParameters" [ "PullRequestParameters" ])
        pull_request_parameters;
      Option.map
        (Field.case "RequiredDeploymentsParameters"
           [ "RequiredDeploymentsParameters" ])
        required_deployments_parameters;
      Option.map
        (Field.case "RequiredStatusChecksParameters"
           [ "RequiredStatusChecksParameters" ])
        required_status_checks_parameters;
      Option.map
        (Field.case "TagNamePatternParameters" [ "TagNamePatternParameters" ])
        tag_name_pattern_parameters;
      Option.map
        (Field.case "UpdateParameters" [ "UpdateParameters" ])
        update_parameters;
      Option.map
        (Field.case "WorkflowsParameters" [ "WorkflowsParameters" ])
        workflows_parameters;
    ]
