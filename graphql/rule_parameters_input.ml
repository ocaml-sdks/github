(** The input object [RuleParametersInput].

Specifies the parameters for a [RepositoryRule] object. Only one of the fields should be specified. *)

open Graphql_select

type t = Types.rule_parameters_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_update]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [update]: Parameters used for the [update] rule type}
 {- [merge_queue]: Parameters used for the [merge_queue] rule type}
 {- [required_deployments]: Parameters used for the [required_deployments] rule type}
 {- [pull_request]: Parameters used for the [pull_request] rule type}
 {- [required_status_checks]: Parameters used for the [required_status_checks] rule type}
 {- [commit_message_pattern]: Parameters used for the [commit_message_pattern] rule type}
 {- [commit_author_email_pattern]: Parameters used for the [commit_author_email_pattern] rule type}
 {- [committer_email_pattern]: Parameters used for the [committer_email_pattern] rule type}
 {- [branch_name_pattern]: Parameters used for the [branch_name_pattern] rule type}
 {- [tag_name_pattern]: Parameters used for the [tag_name_pattern] rule type}
 {- [workflows]: Parameters used for the [workflows] rule type}
 {- [code_scanning]: Parameters used for the [code_scanning] rule type}
 {- [code_quality]: Parameters used for the [code_quality] rule type}
 {- [code_coverage]: Parameters used for the [code_coverage] rule type}
 {- [copilot_code_review]: Parameters used for the [copilot_code_review] rule type}
 {- [file_path_restriction]: Parameters used for the [file_path_restriction] rule type}
 {- [max_file_path_length]: Parameters used for the [max_file_path_length] rule type}
 {- [file_extension_restriction]: Parameters used for the [file_extension_restriction] rule type}
 {- [max_file_size]: Parameters used for the [max_file_size] rule type}} *)
let make ?update ?merge_queue ?required_deployments ?pull_request
    ?required_status_checks ?commit_message_pattern ?commit_author_email_pattern
    ?committer_email_pattern ?branch_name_pattern ?tag_name_pattern ?workflows
    ?code_scanning ?code_quality ?code_coverage ?copilot_code_review
    ?file_path_restriction ?max_file_path_length ?file_extension_restriction
    ?max_file_size () : t =
  Input.make
    [
      Input.opt "update" Input.jsont
        (update : Types.update_parameters_input option);
      Input.opt "mergeQueue" Input.jsont
        (merge_queue : Types.merge_queue_parameters_input option);
      Input.opt "requiredDeployments" Input.jsont
        (required_deployments
          : Types.required_deployments_parameters_input option);
      Input.opt "pullRequest" Input.jsont
        (pull_request : Types.pull_request_parameters_input option);
      Input.opt "requiredStatusChecks" Input.jsont
        (required_status_checks
          : Types.required_status_checks_parameters_input option);
      Input.opt "commitMessagePattern" Input.jsont
        (commit_message_pattern
          : Types.commit_message_pattern_parameters_input option);
      Input.opt "commitAuthorEmailPattern" Input.jsont
        (commit_author_email_pattern
          : Types.commit_author_email_pattern_parameters_input option);
      Input.opt "committerEmailPattern" Input.jsont
        (committer_email_pattern
          : Types.committer_email_pattern_parameters_input option);
      Input.opt "branchNamePattern" Input.jsont
        (branch_name_pattern
          : Types.branch_name_pattern_parameters_input option);
      Input.opt "tagNamePattern" Input.jsont
        (tag_name_pattern : Types.tag_name_pattern_parameters_input option);
      Input.opt "workflows" Input.jsont
        (workflows : Types.workflows_parameters_input option);
      Input.opt "codeScanning" Input.jsont
        (code_scanning : Types.code_scanning_parameters_input option);
      Input.opt "codeQuality" Input.jsont
        (code_quality : Types.code_quality_parameters_input option);
      Input.opt "codeCoverage" Input.jsont
        (code_coverage : Types.code_coverage_parameters_input option);
      Input.opt "copilotCodeReview" Input.jsont
        (copilot_code_review
          : Types.copilot_code_review_parameters_input option);
      Input.opt "filePathRestriction" Input.jsont
        (file_path_restriction
          : Types.file_path_restriction_parameters_input option);
      Input.opt "maxFilePathLength" Input.jsont
        (max_file_path_length
          : Types.max_file_path_length_parameters_input option);
      Input.opt "fileExtensionRestriction" Input.jsont
        (file_extension_restriction
          : Types.file_extension_restriction_parameters_input option);
      Input.opt "maxFileSize" Input.jsont
        (max_file_size : Types.max_file_size_parameters_input option);
    ]

(** [clear_update t] is [t] with the field [update] set to [null], whatever [make] gave it. This is not the same as leaving [~update] out of [make]: see {!make}. *)
let clear_update (t : t) : t = Input.clear "update" t

(** [clear_merge_queue t] is [t] with the field [mergeQueue] set to [null], whatever [make] gave it. This is not the same as leaving [~merge_queue] out of [make]: see {!make}. *)
let clear_merge_queue (t : t) : t = Input.clear "mergeQueue" t

(** [clear_required_deployments t] is [t] with the field [requiredDeployments] set to [null], whatever [make] gave it. This is not the same as leaving [~required_deployments] out of [make]: see {!make}. *)
let clear_required_deployments (t : t) : t = Input.clear "requiredDeployments" t

(** [clear_pull_request t] is [t] with the field [pullRequest] set to [null], whatever [make] gave it. This is not the same as leaving [~pull_request] out of [make]: see {!make}. *)
let clear_pull_request (t : t) : t = Input.clear "pullRequest" t

(** [clear_required_status_checks t] is [t] with the field [requiredStatusChecks] set to [null], whatever [make] gave it. This is not the same as leaving [~required_status_checks] out of [make]: see {!make}. *)
let clear_required_status_checks (t : t) : t =
  Input.clear "requiredStatusChecks" t

(** [clear_commit_message_pattern t] is [t] with the field [commitMessagePattern] set to [null], whatever [make] gave it. This is not the same as leaving [~commit_message_pattern] out of [make]: see {!make}. *)
let clear_commit_message_pattern (t : t) : t =
  Input.clear "commitMessagePattern" t

(** [clear_commit_author_email_pattern t] is [t] with the field [commitAuthorEmailPattern] set to [null], whatever [make] gave it. This is not the same as leaving [~commit_author_email_pattern] out of [make]: see {!make}. *)
let clear_commit_author_email_pattern (t : t) : t =
  Input.clear "commitAuthorEmailPattern" t

(** [clear_committer_email_pattern t] is [t] with the field [committerEmailPattern] set to [null], whatever [make] gave it. This is not the same as leaving [~committer_email_pattern] out of [make]: see {!make}. *)
let clear_committer_email_pattern (t : t) : t =
  Input.clear "committerEmailPattern" t

(** [clear_branch_name_pattern t] is [t] with the field [branchNamePattern] set to [null], whatever [make] gave it. This is not the same as leaving [~branch_name_pattern] out of [make]: see {!make}. *)
let clear_branch_name_pattern (t : t) : t = Input.clear "branchNamePattern" t

(** [clear_tag_name_pattern t] is [t] with the field [tagNamePattern] set to [null], whatever [make] gave it. This is not the same as leaving [~tag_name_pattern] out of [make]: see {!make}. *)
let clear_tag_name_pattern (t : t) : t = Input.clear "tagNamePattern" t

(** [clear_workflows t] is [t] with the field [workflows] set to [null], whatever [make] gave it. This is not the same as leaving [~workflows] out of [make]: see {!make}. *)
let clear_workflows (t : t) : t = Input.clear "workflows" t

(** [clear_code_scanning t] is [t] with the field [codeScanning] set to [null], whatever [make] gave it. This is not the same as leaving [~code_scanning] out of [make]: see {!make}. *)
let clear_code_scanning (t : t) : t = Input.clear "codeScanning" t

(** [clear_code_quality t] is [t] with the field [codeQuality] set to [null], whatever [make] gave it. This is not the same as leaving [~code_quality] out of [make]: see {!make}. *)
let clear_code_quality (t : t) : t = Input.clear "codeQuality" t

(** [clear_code_coverage t] is [t] with the field [codeCoverage] set to [null], whatever [make] gave it. This is not the same as leaving [~code_coverage] out of [make]: see {!make}. *)
let clear_code_coverage (t : t) : t = Input.clear "codeCoverage" t

(** [clear_copilot_code_review t] is [t] with the field [copilotCodeReview] set to [null], whatever [make] gave it. This is not the same as leaving [~copilot_code_review] out of [make]: see {!make}. *)
let clear_copilot_code_review (t : t) : t = Input.clear "copilotCodeReview" t

(** [clear_file_path_restriction t] is [t] with the field [filePathRestriction] set to [null], whatever [make] gave it. This is not the same as leaving [~file_path_restriction] out of [make]: see {!make}. *)
let clear_file_path_restriction (t : t) : t =
  Input.clear "filePathRestriction" t

(** [clear_max_file_path_length t] is [t] with the field [maxFilePathLength] set to [null], whatever [make] gave it. This is not the same as leaving [~max_file_path_length] out of [make]: see {!make}. *)
let clear_max_file_path_length (t : t) : t = Input.clear "maxFilePathLength" t

(** [clear_file_extension_restriction t] is [t] with the field [fileExtensionRestriction] set to [null], whatever [make] gave it. This is not the same as leaving [~file_extension_restriction] out of [make]: see {!make}. *)
let clear_file_extension_restriction (t : t) : t =
  Input.clear "fileExtensionRestriction" t

(** [clear_max_file_size t] is [t] with the field [maxFileSize] set to [null], whatever [make] gave it. This is not the same as leaving [~max_file_size] out of [make]: see {!make}. *)
let clear_max_file_size (t : t) : t = Input.clear "maxFileSize" t
