(** The union [_Entity]. *)

open Graphql_select

type t = Types.entity

(** [on_added_to_merge_queue_event sel] is [sel] on the objects of type [AddedToMergeQueueEvent], and [None] on the others. *)
let on_added_to_merge_queue_event
    (sel : ('a, Types.added_to_merge_queue_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AddedToMergeQueueEvent" [ "AddedToMergeQueueEvent" ] sel

(** [on_added_to_project_event sel] is [sel] on the objects of type [AddedToProjectEvent], and [None] on the others. *)
let on_added_to_project_event
    (sel : ('a, Types.added_to_project_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AddedToProjectEvent" [ "AddedToProjectEvent" ] sel

(** [on_added_to_project_v2_event sel] is [sel] on the objects of type [AddedToProjectV2Event], and [None] on the others. *)
let on_added_to_project_v2_event
    (sel : ('a, Types.added_to_project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AddedToProjectV2Event" [ "AddedToProjectV2Event" ] sel

(** [on_added_to_stack_event sel] is [sel] on the objects of type [AddedToStackEvent], and [None] on the others. *)
let on_added_to_stack_event (sel : ('a, Types.added_to_stack_event) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "AddedToStackEvent" [ "AddedToStackEvent" ] sel

(** [on_app sel] is [sel] on the objects of type [App], and [None] on the others. *)
let on_app (sel : ('a, Types.app) Selection.t) : ('a option, t) Selection.t =
  Field.on "App" [ "App" ] sel

(** [on_assigned_event sel] is [sel] on the objects of type [AssignedEvent], and [None] on the others. *)
let on_assigned_event (sel : ('a, Types.assigned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AssignedEvent" [ "AssignedEvent" ] sel

(** [on_auto_merge_disabled_event sel] is [sel] on the objects of type [AutoMergeDisabledEvent], and [None] on the others. *)
let on_auto_merge_disabled_event
    (sel : ('a, Types.auto_merge_disabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoMergeDisabledEvent" [ "AutoMergeDisabledEvent" ] sel

(** [on_auto_merge_enabled_event sel] is [sel] on the objects of type [AutoMergeEnabledEvent], and [None] on the others. *)
let on_auto_merge_enabled_event
    (sel : ('a, Types.auto_merge_enabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoMergeEnabledEvent" [ "AutoMergeEnabledEvent" ] sel

(** [on_auto_rebase_enabled_event sel] is [sel] on the objects of type [AutoRebaseEnabledEvent], and [None] on the others. *)
let on_auto_rebase_enabled_event
    (sel : ('a, Types.auto_rebase_enabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoRebaseEnabledEvent" [ "AutoRebaseEnabledEvent" ] sel

(** [on_auto_squash_enabled_event sel] is [sel] on the objects of type [AutoSquashEnabledEvent], and [None] on the others. *)
let on_auto_squash_enabled_event
    (sel : ('a, Types.auto_squash_enabled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutoSquashEnabledEvent" [ "AutoSquashEnabledEvent" ] sel

(** [on_automatic_base_change_failed_event sel] is [sel] on the objects of type [AutomaticBaseChangeFailedEvent], and [None] on the others. *)
let on_automatic_base_change_failed_event
    (sel : ('a, Types.automatic_base_change_failed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutomaticBaseChangeFailedEvent"
    [ "AutomaticBaseChangeFailedEvent" ]
    sel

(** [on_automatic_base_change_succeeded_event sel] is [sel] on the objects of type [AutomaticBaseChangeSucceededEvent], and [None] on the others. *)
let on_automatic_base_change_succeeded_event
    (sel : ('a, Types.automatic_base_change_succeeded_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutomaticBaseChangeSucceededEvent"
    [ "AutomaticBaseChangeSucceededEvent" ]
    sel

(** [on_base_ref_changed_event sel] is [sel] on the objects of type [BaseRefChangedEvent], and [None] on the others. *)
let on_base_ref_changed_event
    (sel : ('a, Types.base_ref_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BaseRefChangedEvent" [ "BaseRefChangedEvent" ] sel

(** [on_base_ref_deleted_event sel] is [sel] on the objects of type [BaseRefDeletedEvent], and [None] on the others. *)
let on_base_ref_deleted_event
    (sel : ('a, Types.base_ref_deleted_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BaseRefDeletedEvent" [ "BaseRefDeletedEvent" ] sel

(** [on_base_ref_force_pushed_event sel] is [sel] on the objects of type [BaseRefForcePushedEvent], and [None] on the others. *)
let on_base_ref_force_pushed_event
    (sel : ('a, Types.base_ref_force_pushed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BaseRefForcePushedEvent" [ "BaseRefForcePushedEvent" ] sel

(** [on_blob sel] is [sel] on the objects of type [Blob], and [None] on the others. *)
let on_blob (sel : ('a, Types.blob) Selection.t) : ('a option, t) Selection.t =
  Field.on "Blob" [ "Blob" ] sel

(** [on_blocked_by_added_event sel] is [sel] on the objects of type [BlockedByAddedEvent], and [None] on the others. *)
let on_blocked_by_added_event
    (sel : ('a, Types.blocked_by_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BlockedByAddedEvent" [ "BlockedByAddedEvent" ] sel

(** [on_blocked_by_removed_event sel] is [sel] on the objects of type [BlockedByRemovedEvent], and [None] on the others. *)
let on_blocked_by_removed_event
    (sel : ('a, Types.blocked_by_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BlockedByRemovedEvent" [ "BlockedByRemovedEvent" ] sel

(** [on_blocking_added_event sel] is [sel] on the objects of type [BlockingAddedEvent], and [None] on the others. *)
let on_blocking_added_event (sel : ('a, Types.blocking_added_event) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "BlockingAddedEvent" [ "BlockingAddedEvent" ] sel

(** [on_blocking_removed_event sel] is [sel] on the objects of type [BlockingRemovedEvent], and [None] on the others. *)
let on_blocking_removed_event
    (sel : ('a, Types.blocking_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BlockingRemovedEvent" [ "BlockingRemovedEvent" ] sel

(** [on_bot sel] is [sel] on the objects of type [Bot], and [None] on the others. *)
let on_bot (sel : ('a, Types.bot) Selection.t) : ('a option, t) Selection.t =
  Field.on "Bot" [ "Bot" ] sel

(** [on_branch_protection_rule sel] is [sel] on the objects of type [BranchProtectionRule], and [None] on the others. *)
let on_branch_protection_rule
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BranchProtectionRule" [ "BranchProtectionRule" ] sel

(** [on_bypass_force_push_allowance sel] is [sel] on the objects of type [BypassForcePushAllowance], and [None] on the others. *)
let on_bypass_force_push_allowance
    (sel : ('a, Types.bypass_force_push_allowance) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BypassForcePushAllowance" [ "BypassForcePushAllowance" ] sel

(** [on_bypass_pull_request_allowance sel] is [sel] on the objects of type [BypassPullRequestAllowance], and [None] on the others. *)
let on_bypass_pull_request_allowance
    (sel : ('a, Types.bypass_pull_request_allowance) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BypassPullRequestAllowance" [ "BypassPullRequestAllowance" ] sel

(** [on_cwe sel] is [sel] on the objects of type [CWE], and [None] on the others. *)
let on_cwe (sel : ('a, Types.cwe) Selection.t) : ('a option, t) Selection.t =
  Field.on "CWE" [ "CWE" ] sel

(** [on_check_run sel] is [sel] on the objects of type [CheckRun], and [None] on the others. *)
let on_check_run (sel : ('a, Types.check_run) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CheckRun" [ "CheckRun" ] sel

(** [on_check_suite sel] is [sel] on the objects of type [CheckSuite], and [None] on the others. *)
let on_check_suite (sel : ('a, Types.check_suite) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CheckSuite" [ "CheckSuite" ] sel

(** [on_closed_event sel] is [sel] on the objects of type [ClosedEvent], and [None] on the others. *)
let on_closed_event (sel : ('a, Types.closed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ClosedEvent" [ "ClosedEvent" ] sel

(** [on_code_of_conduct sel] is [sel] on the objects of type [CodeOfConduct], and [None] on the others. *)
let on_code_of_conduct (sel : ('a, Types.code_of_conduct) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CodeOfConduct" [ "CodeOfConduct" ] sel

(** [on_comment_deleted_event sel] is [sel] on the objects of type [CommentDeletedEvent], and [None] on the others. *)
let on_comment_deleted_event
    (sel : ('a, Types.comment_deleted_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommentDeletedEvent" [ "CommentDeletedEvent" ] sel

(** [on_commit sel] is [sel] on the objects of type [Commit], and [None] on the others. *)
let on_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Commit" [ "Commit" ] sel

(** [on_commit_comment sel] is [sel] on the objects of type [CommitComment], and [None] on the others. *)
let on_commit_comment (sel : ('a, Types.commit_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitComment" [ "CommitComment" ] sel

(** [on_commit_comment_thread sel] is [sel] on the objects of type [CommitCommentThread], and [None] on the others. *)
let on_commit_comment_thread
    (sel : ('a, Types.commit_comment_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitCommentThread" [ "CommitCommentThread" ] sel

(** [on_comparison sel] is [sel] on the objects of type [Comparison], and [None] on the others. *)
let on_comparison (sel : ('a, Types.comparison) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comparison" [ "Comparison" ] sel

(** [on_connected_event sel] is [sel] on the objects of type [ConnectedEvent], and [None] on the others. *)
let on_connected_event (sel : ('a, Types.connected_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConnectedEvent" [ "ConnectedEvent" ] sel

(** [on_convert_to_draft_event sel] is [sel] on the objects of type [ConvertToDraftEvent], and [None] on the others. *)
let on_convert_to_draft_event
    (sel : ('a, Types.convert_to_draft_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertToDraftEvent" [ "ConvertToDraftEvent" ] sel

(** [on_converted_from_draft_event sel] is [sel] on the objects of type [ConvertedFromDraftEvent], and [None] on the others. *)
let on_converted_from_draft_event
    (sel : ('a, Types.converted_from_draft_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertedFromDraftEvent" [ "ConvertedFromDraftEvent" ] sel

(** [on_converted_note_to_issue_event sel] is [sel] on the objects of type [ConvertedNoteToIssueEvent], and [None] on the others. *)
let on_converted_note_to_issue_event
    (sel : ('a, Types.converted_note_to_issue_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertedNoteToIssueEvent" [ "ConvertedNoteToIssueEvent" ] sel

(** [on_converted_to_discussion_event sel] is [sel] on the objects of type [ConvertedToDiscussionEvent], and [None] on the others. *)
let on_converted_to_discussion_event
    (sel : ('a, Types.converted_to_discussion_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertedToDiscussionEvent" [ "ConvertedToDiscussionEvent" ] sel

(** [on_cross_referenced_event sel] is [sel] on the objects of type [CrossReferencedEvent], and [None] on the others. *)
let on_cross_referenced_event
    (sel : ('a, Types.cross_referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CrossReferencedEvent" [ "CrossReferencedEvent" ] sel

(** [on_demilestoned_event sel] is [sel] on the objects of type [DemilestonedEvent], and [None] on the others. *)
let on_demilestoned_event (sel : ('a, Types.demilestoned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DemilestonedEvent" [ "DemilestonedEvent" ] sel

(** [on_dependency_graph_manifest sel] is [sel] on the objects of type [DependencyGraphManifest], and [None] on the others. *)
let on_dependency_graph_manifest
    (sel : ('a, Types.dependency_graph_manifest) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DependencyGraphManifest" [ "DependencyGraphManifest" ] sel

(** [on_deploy_key sel] is [sel] on the objects of type [DeployKey], and [None] on the others. *)
let on_deploy_key (sel : ('a, Types.deploy_key) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DeployKey" [ "DeployKey" ] sel

(** [on_deployed_event sel] is [sel] on the objects of type [DeployedEvent], and [None] on the others. *)
let on_deployed_event (sel : ('a, Types.deployed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DeployedEvent" [ "DeployedEvent" ] sel

(** [on_deployment sel] is [sel] on the objects of type [Deployment], and [None] on the others. *)
let on_deployment (sel : ('a, Types.deployment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deployment" [ "Deployment" ] sel

(** [on_deployment_environment_changed_event sel] is [sel] on the objects of type [DeploymentEnvironmentChangedEvent], and [None] on the others. *)
let on_deployment_environment_changed_event
    (sel : ('a, Types.deployment_environment_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DeploymentEnvironmentChangedEvent"
    [ "DeploymentEnvironmentChangedEvent" ]
    sel

(** [on_deployment_review sel] is [sel] on the objects of type [DeploymentReview], and [None] on the others. *)
let on_deployment_review (sel : ('a, Types.deployment_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DeploymentReview" [ "DeploymentReview" ] sel

(** [on_deployment_status sel] is [sel] on the objects of type [DeploymentStatus], and [None] on the others. *)
let on_deployment_status (sel : ('a, Types.deployment_status) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DeploymentStatus" [ "DeploymentStatus" ] sel

(** [on_disconnected_event sel] is [sel] on the objects of type [DisconnectedEvent], and [None] on the others. *)
let on_disconnected_event (sel : ('a, Types.disconnected_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DisconnectedEvent" [ "DisconnectedEvent" ] sel

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_discussion_category sel] is [sel] on the objects of type [DiscussionCategory], and [None] on the others. *)
let on_discussion_category (sel : ('a, Types.discussion_category) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionCategory" [ "DiscussionCategory" ] sel

(** [on_discussion_comment sel] is [sel] on the objects of type [DiscussionComment], and [None] on the others. *)
let on_discussion_comment (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionComment" [ "DiscussionComment" ] sel

(** [on_discussion_poll sel] is [sel] on the objects of type [DiscussionPoll], and [None] on the others. *)
let on_discussion_poll (sel : ('a, Types.discussion_poll) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionPoll" [ "DiscussionPoll" ] sel

(** [on_discussion_poll_option sel] is [sel] on the objects of type [DiscussionPollOption], and [None] on the others. *)
let on_discussion_poll_option
    (sel : ('a, Types.discussion_poll_option) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionPollOption" [ "DiscussionPollOption" ] sel

(** [on_draft_issue sel] is [sel] on the objects of type [DraftIssue], and [None] on the others. *)
let on_draft_issue (sel : ('a, Types.draft_issue) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DraftIssue" [ "DraftIssue" ] sel

(** [on_enterprise sel] is [sel] on the objects of type [Enterprise], and [None] on the others. *)
let on_enterprise (sel : ('a, Types.enterprise) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Enterprise" [ "Enterprise" ] sel

(** [on_enterprise_administrator_invitation sel] is [sel] on the objects of type [EnterpriseAdministratorInvitation], and [None] on the others. *)
let on_enterprise_administrator_invitation
    (sel : ('a, Types.enterprise_administrator_invitation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseAdministratorInvitation"
    [ "EnterpriseAdministratorInvitation" ]
    sel

(** [on_enterprise_identity_provider sel] is [sel] on the objects of type [EnterpriseIdentityProvider], and [None] on the others. *)
let on_enterprise_identity_provider
    (sel : ('a, Types.enterprise_identity_provider) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseIdentityProvider" [ "EnterpriseIdentityProvider" ] sel

(** [on_enterprise_member_invitation sel] is [sel] on the objects of type [EnterpriseMemberInvitation], and [None] on the others. *)
let on_enterprise_member_invitation
    (sel : ('a, Types.enterprise_member_invitation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseMemberInvitation" [ "EnterpriseMemberInvitation" ] sel

(** [on_enterprise_repository_info sel] is [sel] on the objects of type [EnterpriseRepositoryInfo], and [None] on the others. *)
let on_enterprise_repository_info
    (sel : ('a, Types.enterprise_repository_info) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseRepositoryInfo" [ "EnterpriseRepositoryInfo" ] sel

(** [on_enterprise_server_installation sel] is [sel] on the objects of type [EnterpriseServerInstallation], and [None] on the others. *)
let on_enterprise_server_installation
    (sel : ('a, Types.enterprise_server_installation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseServerInstallation" [ "EnterpriseServerInstallation" ] sel

(** [on_enterprise_server_user_account sel] is [sel] on the objects of type [EnterpriseServerUserAccount], and [None] on the others. *)
let on_enterprise_server_user_account
    (sel : ('a, Types.enterprise_server_user_account) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseServerUserAccount" [ "EnterpriseServerUserAccount" ] sel

(** [on_enterprise_server_user_account_email sel] is [sel] on the objects of type [EnterpriseServerUserAccountEmail], and [None] on the others. *)
let on_enterprise_server_user_account_email
    (sel : ('a, Types.enterprise_server_user_account_email) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseServerUserAccountEmail"
    [ "EnterpriseServerUserAccountEmail" ]
    sel

(** [on_enterprise_server_user_accounts_upload sel] is [sel] on the objects of type [EnterpriseServerUserAccountsUpload], and [None] on the others. *)
let on_enterprise_server_user_accounts_upload
    (sel : ('a, Types.enterprise_server_user_accounts_upload) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseServerUserAccountsUpload"
    [ "EnterpriseServerUserAccountsUpload" ]
    sel

(** [on_enterprise_team sel] is [sel] on the objects of type [EnterpriseTeam], and [None] on the others. *)
let on_enterprise_team (sel : ('a, Types.enterprise_team) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseTeam" [ "EnterpriseTeam" ] sel

(** [on_enterprise_user_account sel] is [sel] on the objects of type [EnterpriseUserAccount], and [None] on the others. *)
let on_enterprise_user_account
    (sel : ('a, Types.enterprise_user_account) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseUserAccount" [ "EnterpriseUserAccount" ] sel

(** [on_environment sel] is [sel] on the objects of type [Environment], and [None] on the others. *)
let on_environment (sel : ('a, Types.environment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Environment" [ "Environment" ] sel

(** [on_external_identity sel] is [sel] on the objects of type [ExternalIdentity], and [None] on the others. *)
let on_external_identity (sel : ('a, Types.external_identity) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ExternalIdentity" [ "ExternalIdentity" ] sel

(** [on_gist sel] is [sel] on the objects of type [Gist], and [None] on the others. *)
let on_gist (sel : ('a, Types.gist) Selection.t) : ('a option, t) Selection.t =
  Field.on "Gist" [ "Gist" ] sel

(** [on_gist_comment sel] is [sel] on the objects of type [GistComment], and [None] on the others. *)
let on_gist_comment (sel : ('a, Types.gist_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GistComment" [ "GistComment" ] sel

(** [on_head_ref_deleted_event sel] is [sel] on the objects of type [HeadRefDeletedEvent], and [None] on the others. *)
let on_head_ref_deleted_event
    (sel : ('a, Types.head_ref_deleted_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HeadRefDeletedEvent" [ "HeadRefDeletedEvent" ] sel

(** [on_head_ref_force_pushed_event sel] is [sel] on the objects of type [HeadRefForcePushedEvent], and [None] on the others. *)
let on_head_ref_force_pushed_event
    (sel : ('a, Types.head_ref_force_pushed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HeadRefForcePushedEvent" [ "HeadRefForcePushedEvent" ] sel

(** [on_head_ref_restored_event sel] is [sel] on the objects of type [HeadRefRestoredEvent], and [None] on the others. *)
let on_head_ref_restored_event
    (sel : ('a, Types.head_ref_restored_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HeadRefRestoredEvent" [ "HeadRefRestoredEvent" ] sel

(** [on_ip_allow_list_entry sel] is [sel] on the objects of type [IpAllowListEntry], and [None] on the others. *)
let on_ip_allow_list_entry (sel : ('a, Types.ip_allow_list_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IpAllowListEntry" [ "IpAllowListEntry" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_issue_comment sel] is [sel] on the objects of type [IssueComment], and [None] on the others. *)
let on_issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueComment" [ "IssueComment" ] sel

(** [on_issue_comment_pinned_event sel] is [sel] on the objects of type [IssueCommentPinnedEvent], and [None] on the others. *)
let on_issue_comment_pinned_event
    (sel : ('a, Types.issue_comment_pinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueCommentPinnedEvent" [ "IssueCommentPinnedEvent" ] sel

(** [on_issue_comment_unpinned_event sel] is [sel] on the objects of type [IssueCommentUnpinnedEvent], and [None] on the others. *)
let on_issue_comment_unpinned_event
    (sel : ('a, Types.issue_comment_unpinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueCommentUnpinnedEvent" [ "IssueCommentUnpinnedEvent" ] sel

(** [on_issue_field_added_event sel] is [sel] on the objects of type [IssueFieldAddedEvent], and [None] on the others. *)
let on_issue_field_added_event
    (sel : ('a, Types.issue_field_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldAddedEvent" [ "IssueFieldAddedEvent" ] sel

(** [on_issue_field_changed_event sel] is [sel] on the objects of type [IssueFieldChangedEvent], and [None] on the others. *)
let on_issue_field_changed_event
    (sel : ('a, Types.issue_field_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldChangedEvent" [ "IssueFieldChangedEvent" ] sel

(** [on_issue_field_date sel] is [sel] on the objects of type [IssueFieldDate], and [None] on the others. *)
let on_issue_field_date (sel : ('a, Types.issue_field_date) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldDate" [ "IssueFieldDate" ] sel

(** [on_issue_field_date_value sel] is [sel] on the objects of type [IssueFieldDateValue], and [None] on the others. *)
let on_issue_field_date_value
    (sel : ('a, Types.issue_field_date_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldDateValue" [ "IssueFieldDateValue" ] sel

(** [on_issue_field_multi_select sel] is [sel] on the objects of type [IssueFieldMultiSelect], and [None] on the others. *)
let on_issue_field_multi_select
    (sel : ('a, Types.issue_field_multi_select) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldMultiSelect" [ "IssueFieldMultiSelect" ] sel

(** [on_issue_field_multi_select_value sel] is [sel] on the objects of type [IssueFieldMultiSelectValue], and [None] on the others. *)
let on_issue_field_multi_select_value
    (sel : ('a, Types.issue_field_multi_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldMultiSelectValue" [ "IssueFieldMultiSelectValue" ] sel

(** [on_issue_field_number sel] is [sel] on the objects of type [IssueFieldNumber], and [None] on the others. *)
let on_issue_field_number (sel : ('a, Types.issue_field_number) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldNumber" [ "IssueFieldNumber" ] sel

(** [on_issue_field_number_value sel] is [sel] on the objects of type [IssueFieldNumberValue], and [None] on the others. *)
let on_issue_field_number_value
    (sel : ('a, Types.issue_field_number_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldNumberValue" [ "IssueFieldNumberValue" ] sel

(** [on_issue_field_removed_event sel] is [sel] on the objects of type [IssueFieldRemovedEvent], and [None] on the others. *)
let on_issue_field_removed_event
    (sel : ('a, Types.issue_field_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldRemovedEvent" [ "IssueFieldRemovedEvent" ] sel

(** [on_issue_field_single_select sel] is [sel] on the objects of type [IssueFieldSingleSelect], and [None] on the others. *)
let on_issue_field_single_select
    (sel : ('a, Types.issue_field_single_select) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldSingleSelect" [ "IssueFieldSingleSelect" ] sel

(** [on_issue_field_single_select_option sel] is [sel] on the objects of type [IssueFieldSingleSelectOption], and [None] on the others. *)
let on_issue_field_single_select_option
    (sel : ('a, Types.issue_field_single_select_option) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldSingleSelectOption" [ "IssueFieldSingleSelectOption" ] sel

(** [on_issue_field_single_select_value sel] is [sel] on the objects of type [IssueFieldSingleSelectValue], and [None] on the others. *)
let on_issue_field_single_select_value
    (sel : ('a, Types.issue_field_single_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldSingleSelectValue" [ "IssueFieldSingleSelectValue" ] sel

(** [on_issue_field_text sel] is [sel] on the objects of type [IssueFieldText], and [None] on the others. *)
let on_issue_field_text (sel : ('a, Types.issue_field_text) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldText" [ "IssueFieldText" ] sel

(** [on_issue_field_text_value sel] is [sel] on the objects of type [IssueFieldTextValue], and [None] on the others. *)
let on_issue_field_text_value
    (sel : ('a, Types.issue_field_text_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldTextValue" [ "IssueFieldTextValue" ] sel

(** [on_issue_type sel] is [sel] on the objects of type [IssueType], and [None] on the others. *)
let on_issue_type (sel : ('a, Types.issue_type) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueType" [ "IssueType" ] sel

(** [on_issue_type_added_event sel] is [sel] on the objects of type [IssueTypeAddedEvent], and [None] on the others. *)
let on_issue_type_added_event
    (sel : ('a, Types.issue_type_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueTypeAddedEvent" [ "IssueTypeAddedEvent" ] sel

(** [on_issue_type_changed_event sel] is [sel] on the objects of type [IssueTypeChangedEvent], and [None] on the others. *)
let on_issue_type_changed_event
    (sel : ('a, Types.issue_type_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueTypeChangedEvent" [ "IssueTypeChangedEvent" ] sel

(** [on_issue_type_removed_event sel] is [sel] on the objects of type [IssueTypeRemovedEvent], and [None] on the others. *)
let on_issue_type_removed_event
    (sel : ('a, Types.issue_type_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueTypeRemovedEvent" [ "IssueTypeRemovedEvent" ] sel

(** [on_label sel] is [sel] on the objects of type [Label], and [None] on the others. *)
let on_label (sel : ('a, Types.label) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Label" [ "Label" ] sel

(** [on_labeled_event sel] is [sel] on the objects of type [LabeledEvent], and [None] on the others. *)
let on_labeled_event (sel : ('a, Types.labeled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LabeledEvent" [ "LabeledEvent" ] sel

(** [on_language sel] is [sel] on the objects of type [Language], and [None] on the others. *)
let on_language (sel : ('a, Types.language) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Language" [ "Language" ] sel

(** [on_license sel] is [sel] on the objects of type [License], and [None] on the others. *)
let on_license (sel : ('a, Types.license) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "License" [ "License" ] sel

(** [on_linked_branch sel] is [sel] on the objects of type [LinkedBranch], and [None] on the others. *)
let on_linked_branch (sel : ('a, Types.linked_branch) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LinkedBranch" [ "LinkedBranch" ] sel

(** [on_locked_event sel] is [sel] on the objects of type [LockedEvent], and [None] on the others. *)
let on_locked_event (sel : ('a, Types.locked_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LockedEvent" [ "LockedEvent" ] sel

(** [on_mannequin sel] is [sel] on the objects of type [Mannequin], and [None] on the others. *)
let on_mannequin (sel : ('a, Types.mannequin) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Mannequin" [ "Mannequin" ] sel

(** [on_marked_as_duplicate_event sel] is [sel] on the objects of type [MarkedAsDuplicateEvent], and [None] on the others. *)
let on_marked_as_duplicate_event
    (sel : ('a, Types.marked_as_duplicate_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MarkedAsDuplicateEvent" [ "MarkedAsDuplicateEvent" ] sel

(** [on_marketplace_category sel] is [sel] on the objects of type [MarketplaceCategory], and [None] on the others. *)
let on_marketplace_category (sel : ('a, Types.marketplace_category) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "MarketplaceCategory" [ "MarketplaceCategory" ] sel

(** [on_marketplace_listing sel] is [sel] on the objects of type [MarketplaceListing], and [None] on the others. *)
let on_marketplace_listing (sel : ('a, Types.marketplace_listing) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MarketplaceListing" [ "MarketplaceListing" ] sel

(** [on_member_feature_request_notification sel] is [sel] on the objects of type [MemberFeatureRequestNotification], and [None] on the others. *)
let on_member_feature_request_notification
    (sel : ('a, Types.member_feature_request_notification) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberFeatureRequestNotification"
    [ "MemberFeatureRequestNotification" ]
    sel

(** [on_members_can_delete_repos_clear_audit_entry sel] is [sel] on the objects of type [MembersCanDeleteReposClearAuditEntry], and [None] on the others. *)
let on_members_can_delete_repos_clear_audit_entry
    (sel : ('a, Types.members_can_delete_repos_clear_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MembersCanDeleteReposClearAuditEntry"
    [ "MembersCanDeleteReposClearAuditEntry" ]
    sel

(** [on_members_can_delete_repos_disable_audit_entry sel] is [sel] on the objects of type [MembersCanDeleteReposDisableAuditEntry], and [None] on the others. *)
let on_members_can_delete_repos_disable_audit_entry
    (sel : ('a, Types.members_can_delete_repos_disable_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "MembersCanDeleteReposDisableAuditEntry"
    [ "MembersCanDeleteReposDisableAuditEntry" ]
    sel

(** [on_members_can_delete_repos_enable_audit_entry sel] is [sel] on the objects of type [MembersCanDeleteReposEnableAuditEntry], and [None] on the others. *)
let on_members_can_delete_repos_enable_audit_entry
    (sel : ('a, Types.members_can_delete_repos_enable_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "MembersCanDeleteReposEnableAuditEntry"
    [ "MembersCanDeleteReposEnableAuditEntry" ]
    sel

(** [on_mentioned_event sel] is [sel] on the objects of type [MentionedEvent], and [None] on the others. *)
let on_mentioned_event (sel : ('a, Types.mentioned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MentionedEvent" [ "MentionedEvent" ] sel

(** [on_merge_queue sel] is [sel] on the objects of type [MergeQueue], and [None] on the others. *)
let on_merge_queue (sel : ('a, Types.merge_queue) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MergeQueue" [ "MergeQueue" ] sel

(** [on_merge_queue_entry sel] is [sel] on the objects of type [MergeQueueEntry], and [None] on the others. *)
let on_merge_queue_entry (sel : ('a, Types.merge_queue_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MergeQueueEntry" [ "MergeQueueEntry" ] sel

(** [on_merged_event sel] is [sel] on the objects of type [MergedEvent], and [None] on the others. *)
let on_merged_event (sel : ('a, Types.merged_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MergedEvent" [ "MergedEvent" ] sel

(** [on_migration_source sel] is [sel] on the objects of type [MigrationSource], and [None] on the others. *)
let on_migration_source (sel : ('a, Types.migration_source) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MigrationSource" [ "MigrationSource" ] sel

(** [on_milestone sel] is [sel] on the objects of type [Milestone], and [None] on the others. *)
let on_milestone (sel : ('a, Types.milestone) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Milestone" [ "Milestone" ] sel

(** [on_milestoned_event sel] is [sel] on the objects of type [MilestonedEvent], and [None] on the others. *)
let on_milestoned_event (sel : ('a, Types.milestoned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MilestonedEvent" [ "MilestonedEvent" ] sel

(** [on_moved_columns_in_project_event sel] is [sel] on the objects of type [MovedColumnsInProjectEvent], and [None] on the others. *)
let on_moved_columns_in_project_event
    (sel : ('a, Types.moved_columns_in_project_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MovedColumnsInProjectEvent" [ "MovedColumnsInProjectEvent" ] sel

(** [on_oidc_provider sel] is [sel] on the objects of type [OIDCProvider], and [None] on the others. *)
let on_oidc_provider (sel : ('a, Types.oidc_provider) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OIDCProvider" [ "OIDCProvider" ] sel

(** [on_oauth_application_create_audit_entry sel] is [sel] on the objects of type [OauthApplicationCreateAuditEntry], and [None] on the others. *)
let on_oauth_application_create_audit_entry
    (sel : ('a, Types.oauth_application_create_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OauthApplicationCreateAuditEntry"
    [ "OauthApplicationCreateAuditEntry" ]
    sel

(** [on_org_add_billing_manager_audit_entry sel] is [sel] on the objects of type [OrgAddBillingManagerAuditEntry], and [None] on the others. *)
let on_org_add_billing_manager_audit_entry
    (sel : ('a, Types.org_add_billing_manager_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgAddBillingManagerAuditEntry"
    [ "OrgAddBillingManagerAuditEntry" ]
    sel

(** [on_org_add_member_audit_entry sel] is [sel] on the objects of type [OrgAddMemberAuditEntry], and [None] on the others. *)
let on_org_add_member_audit_entry
    (sel : ('a, Types.org_add_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgAddMemberAuditEntry" [ "OrgAddMemberAuditEntry" ] sel

(** [on_org_block_user_audit_entry sel] is [sel] on the objects of type [OrgBlockUserAuditEntry], and [None] on the others. *)
let on_org_block_user_audit_entry
    (sel : ('a, Types.org_block_user_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgBlockUserAuditEntry" [ "OrgBlockUserAuditEntry" ] sel

(** [on_org_config_disable_collaborators_only_audit_entry sel] is [sel] on the objects of type [OrgConfigDisableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_org_config_disable_collaborators_only_audit_entry
    (sel :
      ('a, Types.org_config_disable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "OrgConfigDisableCollaboratorsOnlyAuditEntry"
    [ "OrgConfigDisableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_org_config_enable_collaborators_only_audit_entry sel] is [sel] on the objects of type [OrgConfigEnableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_org_config_enable_collaborators_only_audit_entry
    (sel :
      ('a, Types.org_config_enable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "OrgConfigEnableCollaboratorsOnlyAuditEntry"
    [ "OrgConfigEnableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_org_create_audit_entry sel] is [sel] on the objects of type [OrgCreateAuditEntry], and [None] on the others. *)
let on_org_create_audit_entry
    (sel : ('a, Types.org_create_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgCreateAuditEntry" [ "OrgCreateAuditEntry" ] sel

(** [on_org_disable_oauth_app_restrictions_audit_entry sel] is [sel] on the objects of type [OrgDisableOauthAppRestrictionsAuditEntry], and [None] on the others. *)
let on_org_disable_oauth_app_restrictions_audit_entry
    (sel :
      ('a, Types.org_disable_oauth_app_restrictions_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgDisableOauthAppRestrictionsAuditEntry"
    [ "OrgDisableOauthAppRestrictionsAuditEntry" ]
    sel

(** [on_org_disable_saml_audit_entry sel] is [sel] on the objects of type [OrgDisableSamlAuditEntry], and [None] on the others. *)
let on_org_disable_saml_audit_entry
    (sel : ('a, Types.org_disable_saml_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgDisableSamlAuditEntry" [ "OrgDisableSamlAuditEntry" ] sel

(** [on_org_disable_two_factor_requirement_audit_entry sel] is [sel] on the objects of type [OrgDisableTwoFactorRequirementAuditEntry], and [None] on the others. *)
let on_org_disable_two_factor_requirement_audit_entry
    (sel :
      ('a, Types.org_disable_two_factor_requirement_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgDisableTwoFactorRequirementAuditEntry"
    [ "OrgDisableTwoFactorRequirementAuditEntry" ]
    sel

(** [on_org_enable_oauth_app_restrictions_audit_entry sel] is [sel] on the objects of type [OrgEnableOauthAppRestrictionsAuditEntry], and [None] on the others. *)
let on_org_enable_oauth_app_restrictions_audit_entry
    (sel :
      ('a, Types.org_enable_oauth_app_restrictions_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgEnableOauthAppRestrictionsAuditEntry"
    [ "OrgEnableOauthAppRestrictionsAuditEntry" ]
    sel

(** [on_org_enable_saml_audit_entry sel] is [sel] on the objects of type [OrgEnableSamlAuditEntry], and [None] on the others. *)
let on_org_enable_saml_audit_entry
    (sel : ('a, Types.org_enable_saml_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgEnableSamlAuditEntry" [ "OrgEnableSamlAuditEntry" ] sel

(** [on_org_enable_two_factor_requirement_audit_entry sel] is [sel] on the objects of type [OrgEnableTwoFactorRequirementAuditEntry], and [None] on the others. *)
let on_org_enable_two_factor_requirement_audit_entry
    (sel :
      ('a, Types.org_enable_two_factor_requirement_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgEnableTwoFactorRequirementAuditEntry"
    [ "OrgEnableTwoFactorRequirementAuditEntry" ]
    sel

(** [on_org_invite_member_audit_entry sel] is [sel] on the objects of type [OrgInviteMemberAuditEntry], and [None] on the others. *)
let on_org_invite_member_audit_entry
    (sel : ('a, Types.org_invite_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgInviteMemberAuditEntry" [ "OrgInviteMemberAuditEntry" ] sel

(** [on_org_invite_to_business_audit_entry sel] is [sel] on the objects of type [OrgInviteToBusinessAuditEntry], and [None] on the others. *)
let on_org_invite_to_business_audit_entry
    (sel : ('a, Types.org_invite_to_business_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgInviteToBusinessAuditEntry"
    [ "OrgInviteToBusinessAuditEntry" ]
    sel

(** [on_org_oauth_app_access_approved_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessApprovedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_approved_audit_entry
    (sel : ('a, Types.org_oauth_app_access_approved_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessApprovedAuditEntry"
    [ "OrgOauthAppAccessApprovedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_blocked_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessBlockedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_blocked_audit_entry
    (sel : ('a, Types.org_oauth_app_access_blocked_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessBlockedAuditEntry"
    [ "OrgOauthAppAccessBlockedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_denied_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessDeniedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_denied_audit_entry
    (sel : ('a, Types.org_oauth_app_access_denied_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessDeniedAuditEntry"
    [ "OrgOauthAppAccessDeniedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_requested_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessRequestedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_requested_audit_entry
    (sel : ('a, Types.org_oauth_app_access_requested_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessRequestedAuditEntry"
    [ "OrgOauthAppAccessRequestedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_unblocked_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessUnblockedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_unblocked_audit_entry
    (sel : ('a, Types.org_oauth_app_access_unblocked_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessUnblockedAuditEntry"
    [ "OrgOauthAppAccessUnblockedAuditEntry" ]
    sel

(** [on_org_remove_billing_manager_audit_entry sel] is [sel] on the objects of type [OrgRemoveBillingManagerAuditEntry], and [None] on the others. *)
let on_org_remove_billing_manager_audit_entry
    (sel : ('a, Types.org_remove_billing_manager_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgRemoveBillingManagerAuditEntry"
    [ "OrgRemoveBillingManagerAuditEntry" ]
    sel

(** [on_org_remove_member_audit_entry sel] is [sel] on the objects of type [OrgRemoveMemberAuditEntry], and [None] on the others. *)
let on_org_remove_member_audit_entry
    (sel : ('a, Types.org_remove_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgRemoveMemberAuditEntry" [ "OrgRemoveMemberAuditEntry" ] sel

(** [on_org_remove_outside_collaborator_audit_entry sel] is [sel] on the objects of type [OrgRemoveOutsideCollaboratorAuditEntry], and [None] on the others. *)
let on_org_remove_outside_collaborator_audit_entry
    (sel : ('a, Types.org_remove_outside_collaborator_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "OrgRemoveOutsideCollaboratorAuditEntry"
    [ "OrgRemoveOutsideCollaboratorAuditEntry" ]
    sel

(** [on_org_restore_member_audit_entry sel] is [sel] on the objects of type [OrgRestoreMemberAuditEntry], and [None] on the others. *)
let on_org_restore_member_audit_entry
    (sel : ('a, Types.org_restore_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgRestoreMemberAuditEntry" [ "OrgRestoreMemberAuditEntry" ] sel

(** [on_org_unblock_user_audit_entry sel] is [sel] on the objects of type [OrgUnblockUserAuditEntry], and [None] on the others. *)
let on_org_unblock_user_audit_entry
    (sel : ('a, Types.org_unblock_user_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgUnblockUserAuditEntry" [ "OrgUnblockUserAuditEntry" ] sel

(** [on_org_update_default_repository_permission_audit_entry sel] is [sel] on the objects of type [OrgUpdateDefaultRepositoryPermissionAuditEntry], and [None] on the others. *)
let on_org_update_default_repository_permission_audit_entry
    (sel :
      ( 'a,
        Types.org_update_default_repository_permission_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgUpdateDefaultRepositoryPermissionAuditEntry"
    [ "OrgUpdateDefaultRepositoryPermissionAuditEntry" ]
    sel

(** [on_org_update_member_audit_entry sel] is [sel] on the objects of type [OrgUpdateMemberAuditEntry], and [None] on the others. *)
let on_org_update_member_audit_entry
    (sel : ('a, Types.org_update_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgUpdateMemberAuditEntry" [ "OrgUpdateMemberAuditEntry" ] sel

(** [on_org_update_member_repository_creation_permission_audit_entry sel] is [sel] on the objects of type [OrgUpdateMemberRepositoryCreationPermissionAuditEntry], and [None] on the others. *)
let on_org_update_member_repository_creation_permission_audit_entry
    (sel :
      ( 'a,
        Types.org_update_member_repository_creation_permission_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgUpdateMemberRepositoryCreationPermissionAuditEntry"
    [ "OrgUpdateMemberRepositoryCreationPermissionAuditEntry" ]
    sel

(** [on_org_update_member_repository_invitation_permission_audit_entry sel] is [sel] on the objects of type [OrgUpdateMemberRepositoryInvitationPermissionAuditEntry], and [None] on the others. *)
let on_org_update_member_repository_invitation_permission_audit_entry
    (sel :
      ( 'a,
        Types.org_update_member_repository_invitation_permission_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry"
    [ "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry" ]
    sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_organization_identity_provider sel] is [sel] on the objects of type [OrganizationIdentityProvider], and [None] on the others. *)
let on_organization_identity_provider
    (sel : ('a, Types.organization_identity_provider) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationIdentityProvider" [ "OrganizationIdentityProvider" ] sel

(** [on_organization_invitation sel] is [sel] on the objects of type [OrganizationInvitation], and [None] on the others. *)
let on_organization_invitation
    (sel : ('a, Types.organization_invitation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationInvitation" [ "OrganizationInvitation" ] sel

(** [on_package sel] is [sel] on the objects of type [Package], and [None] on the others. *)
let on_package (sel : ('a, Types.package) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Package" [ "Package" ] sel

(** [on_package_file sel] is [sel] on the objects of type [PackageFile], and [None] on the others. *)
let on_package_file (sel : ('a, Types.package_file) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageFile" [ "PackageFile" ] sel

(** [on_package_tag sel] is [sel] on the objects of type [PackageTag], and [None] on the others. *)
let on_package_tag (sel : ('a, Types.package_tag) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageTag" [ "PackageTag" ] sel

(** [on_package_version sel] is [sel] on the objects of type [PackageVersion], and [None] on the others. *)
let on_package_version (sel : ('a, Types.package_version) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageVersion" [ "PackageVersion" ] sel

(** [on_parent_issue_added_event sel] is [sel] on the objects of type [ParentIssueAddedEvent], and [None] on the others. *)
let on_parent_issue_added_event
    (sel : ('a, Types.parent_issue_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ParentIssueAddedEvent" [ "ParentIssueAddedEvent" ] sel

(** [on_parent_issue_removed_event sel] is [sel] on the objects of type [ParentIssueRemovedEvent], and [None] on the others. *)
let on_parent_issue_removed_event
    (sel : ('a, Types.parent_issue_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ParentIssueRemovedEvent" [ "ParentIssueRemovedEvent" ] sel

(** [on_pending_assignee_suggestion sel] is [sel] on the objects of type [PendingAssigneeSuggestion], and [None] on the others. *)
let on_pending_assignee_suggestion
    (sel : ('a, Types.pending_assignee_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingAssigneeSuggestion" [ "PendingAssigneeSuggestion" ] sel

(** [on_pending_close_suggestion sel] is [sel] on the objects of type [PendingCloseSuggestion], and [None] on the others. *)
let on_pending_close_suggestion
    (sel : ('a, Types.pending_close_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingCloseSuggestion" [ "PendingCloseSuggestion" ] sel

(** [on_pending_field_suggestion sel] is [sel] on the objects of type [PendingFieldSuggestion], and [None] on the others. *)
let on_pending_field_suggestion
    (sel : ('a, Types.pending_field_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingFieldSuggestion" [ "PendingFieldSuggestion" ] sel

(** [on_pending_label_suggestion sel] is [sel] on the objects of type [PendingLabelSuggestion], and [None] on the others. *)
let on_pending_label_suggestion
    (sel : ('a, Types.pending_label_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingLabelSuggestion" [ "PendingLabelSuggestion" ] sel

(** [on_pending_type_suggestion sel] is [sel] on the objects of type [PendingTypeSuggestion], and [None] on the others. *)
let on_pending_type_suggestion
    (sel : ('a, Types.pending_type_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingTypeSuggestion" [ "PendingTypeSuggestion" ] sel

(** [on_pinned_discussion sel] is [sel] on the objects of type [PinnedDiscussion], and [None] on the others. *)
let on_pinned_discussion (sel : ('a, Types.pinned_discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PinnedDiscussion" [ "PinnedDiscussion" ] sel

(** [on_pinned_environment sel] is [sel] on the objects of type [PinnedEnvironment], and [None] on the others. *)
let on_pinned_environment (sel : ('a, Types.pinned_environment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PinnedEnvironment" [ "PinnedEnvironment" ] sel

(** [on_pinned_event sel] is [sel] on the objects of type [PinnedEvent], and [None] on the others. *)
let on_pinned_event (sel : ('a, Types.pinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PinnedEvent" [ "PinnedEvent" ] sel

(** [on_pinned_issue sel] is [sel] on the objects of type [PinnedIssue], and [None] on the others. *)
let on_pinned_issue (sel : ('a, Types.pinned_issue) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PinnedIssue" [ "PinnedIssue" ] sel

(** [on_pinned_issue_comment sel] is [sel] on the objects of type [PinnedIssueComment], and [None] on the others. *)
let on_pinned_issue_comment (sel : ('a, Types.pinned_issue_comment) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "PinnedIssueComment" [ "PinnedIssueComment" ] sel

(** [on_planning_status sel] is [sel] on the objects of type [PlanningStatus], and [None] on the others. *)
let on_planning_status (sel : ('a, Types.planning_status) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PlanningStatus" [ "PlanningStatus" ] sel

(** [on_private_repository_forking_disable_audit_entry sel] is [sel] on the objects of type [PrivateRepositoryForkingDisableAuditEntry], and [None] on the others. *)
let on_private_repository_forking_disable_audit_entry
    (sel :
      ('a, Types.private_repository_forking_disable_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PrivateRepositoryForkingDisableAuditEntry"
    [ "PrivateRepositoryForkingDisableAuditEntry" ]
    sel

(** [on_private_repository_forking_enable_audit_entry sel] is [sel] on the objects of type [PrivateRepositoryForkingEnableAuditEntry], and [None] on the others. *)
let on_private_repository_forking_enable_audit_entry
    (sel :
      ('a, Types.private_repository_forking_enable_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PrivateRepositoryForkingEnableAuditEntry"
    [ "PrivateRepositoryForkingEnableAuditEntry" ]
    sel

(** [on_project sel] is [sel] on the objects of type [Project], and [None] on the others. *)
let on_project (sel : ('a, Types.project) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Project" [ "Project" ] sel

(** [on_project_card sel] is [sel] on the objects of type [ProjectCard], and [None] on the others. *)
let on_project_card (sel : ('a, Types.project_card) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectCard" [ "ProjectCard" ] sel

(** [on_project_column sel] is [sel] on the objects of type [ProjectColumn], and [None] on the others. *)
let on_project_column (sel : ('a, Types.project_column) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectColumn" [ "ProjectColumn" ] sel

(** [on_project_v2 sel] is [sel] on the objects of type [ProjectV2], and [None] on the others. *)
let on_project_v2 (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2" [ "ProjectV2" ] sel

(** [on_project_v2_field sel] is [sel] on the objects of type [ProjectV2Field], and [None] on the others. *)
let on_project_v2_field (sel : ('a, Types.project_v2_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Field" [ "ProjectV2Field" ] sel

(** [on_project_v2_item sel] is [sel] on the objects of type [ProjectV2Item], and [None] on the others. *)
let on_project_v2_item (sel : ('a, Types.project_v2_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Item" [ "ProjectV2Item" ] sel

(** [on_project_v2_item_field_date_value sel] is [sel] on the objects of type [ProjectV2ItemFieldDateValue], and [None] on the others. *)
let on_project_v2_item_field_date_value
    (sel : ('a, Types.project_v2_item_field_date_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldDateValue" [ "ProjectV2ItemFieldDateValue" ] sel

(** [on_project_v2_item_field_iteration_value sel] is [sel] on the objects of type [ProjectV2ItemFieldIterationValue], and [None] on the others. *)
let on_project_v2_item_field_iteration_value
    (sel : ('a, Types.project_v2_item_field_iteration_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldIterationValue"
    [ "ProjectV2ItemFieldIterationValue" ]
    sel

(** [on_project_v2_item_field_multi_select_value sel] is [sel] on the objects of type [ProjectV2ItemFieldMultiSelectValue], and [None] on the others. *)
let on_project_v2_item_field_multi_select_value
    (sel : ('a, Types.project_v2_item_field_multi_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldMultiSelectValue"
    [ "ProjectV2ItemFieldMultiSelectValue" ]
    sel

(** [on_project_v2_item_field_number_value sel] is [sel] on the objects of type [ProjectV2ItemFieldNumberValue], and [None] on the others. *)
let on_project_v2_item_field_number_value
    (sel : ('a, Types.project_v2_item_field_number_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldNumberValue"
    [ "ProjectV2ItemFieldNumberValue" ]
    sel

(** [on_project_v2_item_field_single_select_value sel] is [sel] on the objects of type [ProjectV2ItemFieldSingleSelectValue], and [None] on the others. *)
let on_project_v2_item_field_single_select_value
    (sel : ('a, Types.project_v2_item_field_single_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldSingleSelectValue"
    [ "ProjectV2ItemFieldSingleSelectValue" ]
    sel

(** [on_project_v2_item_field_text_value sel] is [sel] on the objects of type [ProjectV2ItemFieldTextValue], and [None] on the others. *)
let on_project_v2_item_field_text_value
    (sel : ('a, Types.project_v2_item_field_text_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldTextValue" [ "ProjectV2ItemFieldTextValue" ] sel

(** [on_project_v2_item_status_changed_event sel] is [sel] on the objects of type [ProjectV2ItemStatusChangedEvent], and [None] on the others. *)
let on_project_v2_item_status_changed_event
    (sel : ('a, Types.project_v2_item_status_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemStatusChangedEvent"
    [ "ProjectV2ItemStatusChangedEvent" ]
    sel

(** [on_project_v2_iteration_field sel] is [sel] on the objects of type [ProjectV2IterationField], and [None] on the others. *)
let on_project_v2_iteration_field
    (sel : ('a, Types.project_v2_iteration_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2IterationField" [ "ProjectV2IterationField" ] sel

(** [on_project_v2_multi_select_field sel] is [sel] on the objects of type [ProjectV2MultiSelectField], and [None] on the others. *)
let on_project_v2_multi_select_field
    (sel : ('a, Types.project_v2_multi_select_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2MultiSelectField" [ "ProjectV2MultiSelectField" ] sel

(** [on_project_v2_single_select_field sel] is [sel] on the objects of type [ProjectV2SingleSelectField], and [None] on the others. *)
let on_project_v2_single_select_field
    (sel : ('a, Types.project_v2_single_select_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2SingleSelectField" [ "ProjectV2SingleSelectField" ] sel

(** [on_project_v2_status_update sel] is [sel] on the objects of type [ProjectV2StatusUpdate], and [None] on the others. *)
let on_project_v2_status_update
    (sel : ('a, Types.project_v2_status_update) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2StatusUpdate" [ "ProjectV2StatusUpdate" ] sel

(** [on_project_v2_view sel] is [sel] on the objects of type [ProjectV2View], and [None] on the others. *)
let on_project_v2_view (sel : ('a, Types.project_v2_view) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2View" [ "ProjectV2View" ] sel

(** [on_project_v2_workflow sel] is [sel] on the objects of type [ProjectV2Workflow], and [None] on the others. *)
let on_project_v2_workflow (sel : ('a, Types.project_v2_workflow) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Workflow" [ "ProjectV2Workflow" ] sel

(** [on_public_key sel] is [sel] on the objects of type [PublicKey], and [None] on the others. *)
let on_public_key (sel : ('a, Types.public_key) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PublicKey" [ "PublicKey" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

(** [on_pull_request_commit sel] is [sel] on the objects of type [PullRequestCommit], and [None] on the others. *)
let on_pull_request_commit (sel : ('a, Types.pull_request_commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestCommit" [ "PullRequestCommit" ] sel

(** [on_pull_request_commit_comment_thread sel] is [sel] on the objects of type [PullRequestCommitCommentThread], and [None] on the others. *)
let on_pull_request_commit_comment_thread
    (sel : ('a, Types.pull_request_commit_comment_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestCommitCommentThread"
    [ "PullRequestCommitCommentThread" ]
    sel

(** [on_pull_request_review sel] is [sel] on the objects of type [PullRequestReview], and [None] on the others. *)
let on_pull_request_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReview" [ "PullRequestReview" ] sel

(** [on_pull_request_review_comment sel] is [sel] on the objects of type [PullRequestReviewComment], and [None] on the others. *)
let on_pull_request_review_comment
    (sel : ('a, Types.pull_request_review_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewComment" [ "PullRequestReviewComment" ] sel

(** [on_pull_request_review_thread sel] is [sel] on the objects of type [PullRequestReviewThread], and [None] on the others. *)
let on_pull_request_review_thread
    (sel : ('a, Types.pull_request_review_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewThread" [ "PullRequestReviewThread" ] sel

(** [on_pull_request_stack sel] is [sel] on the objects of type [PullRequestStack], and [None] on the others. *)
let on_pull_request_stack (sel : ('a, Types.pull_request_stack) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestStack" [ "PullRequestStack" ] sel

(** [on_pull_request_stack_entry sel] is [sel] on the objects of type [PullRequestStackEntry], and [None] on the others. *)
let on_pull_request_stack_entry
    (sel : ('a, Types.pull_request_stack_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestStackEntry" [ "PullRequestStackEntry" ] sel

(** [on_pull_request_thread sel] is [sel] on the objects of type [PullRequestThread], and [None] on the others. *)
let on_pull_request_thread (sel : ('a, Types.pull_request_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestThread" [ "PullRequestThread" ] sel

(** [on_push sel] is [sel] on the objects of type [Push], and [None] on the others. *)
let on_push (sel : ('a, Types.push) Selection.t) : ('a option, t) Selection.t =
  Field.on "Push" [ "Push" ] sel

(** [on_push_allowance sel] is [sel] on the objects of type [PushAllowance], and [None] on the others. *)
let on_push_allowance (sel : ('a, Types.push_allowance) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PushAllowance" [ "PushAllowance" ] sel

(** [on_query sel] is [sel] on the objects of type [Query], and [None] on the others. *)
let on_query (sel : ('a, Types.query) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Query" [ "Query" ] sel

(** [on_reaction sel] is [sel] on the objects of type [Reaction], and [None] on the others. *)
let on_reaction (sel : ('a, Types.reaction) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Reaction" [ "Reaction" ] sel

(** [on_ready_for_review_event sel] is [sel] on the objects of type [ReadyForReviewEvent], and [None] on the others. *)
let on_ready_for_review_event
    (sel : ('a, Types.ready_for_review_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReadyForReviewEvent" [ "ReadyForReviewEvent" ] sel

(** [on_ref sel] is [sel] on the objects of type [Ref], and [None] on the others. *)
let on_ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t =
  Field.on "Ref" [ "Ref" ] sel

(** [on_referenced_event sel] is [sel] on the objects of type [ReferencedEvent], and [None] on the others. *)
let on_referenced_event (sel : ('a, Types.referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReferencedEvent" [ "ReferencedEvent" ] sel

(** [on_release sel] is [sel] on the objects of type [Release], and [None] on the others. *)
let on_release (sel : ('a, Types.release) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Release" [ "Release" ] sel

(** [on_release_asset sel] is [sel] on the objects of type [ReleaseAsset], and [None] on the others. *)
let on_release_asset (sel : ('a, Types.release_asset) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReleaseAsset" [ "ReleaseAsset" ] sel

(** [on_removed_from_merge_queue_event sel] is [sel] on the objects of type [RemovedFromMergeQueueEvent], and [None] on the others. *)
let on_removed_from_merge_queue_event
    (sel : ('a, Types.removed_from_merge_queue_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromMergeQueueEvent" [ "RemovedFromMergeQueueEvent" ] sel

(** [on_removed_from_project_event sel] is [sel] on the objects of type [RemovedFromProjectEvent], and [None] on the others. *)
let on_removed_from_project_event
    (sel : ('a, Types.removed_from_project_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromProjectEvent" [ "RemovedFromProjectEvent" ] sel

(** [on_removed_from_project_v2_event sel] is [sel] on the objects of type [RemovedFromProjectV2Event], and [None] on the others. *)
let on_removed_from_project_v2_event
    (sel : ('a, Types.removed_from_project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromProjectV2Event" [ "RemovedFromProjectV2Event" ] sel

(** [on_removed_from_stack_event sel] is [sel] on the objects of type [RemovedFromStackEvent], and [None] on the others. *)
let on_removed_from_stack_event
    (sel : ('a, Types.removed_from_stack_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromStackEvent" [ "RemovedFromStackEvent" ] sel

(** [on_renamed_title_event sel] is [sel] on the objects of type [RenamedTitleEvent], and [None] on the others. *)
let on_renamed_title_event (sel : ('a, Types.renamed_title_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RenamedTitleEvent" [ "RenamedTitleEvent" ] sel

(** [on_reopened_event sel] is [sel] on the objects of type [ReopenedEvent], and [None] on the others. *)
let on_reopened_event (sel : ('a, Types.reopened_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReopenedEvent" [ "ReopenedEvent" ] sel

(** [on_repo_access_audit_entry sel] is [sel] on the objects of type [RepoAccessAuditEntry], and [None] on the others. *)
let on_repo_access_audit_entry
    (sel : ('a, Types.repo_access_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoAccessAuditEntry" [ "RepoAccessAuditEntry" ] sel

(** [on_repo_add_member_audit_entry sel] is [sel] on the objects of type [RepoAddMemberAuditEntry], and [None] on the others. *)
let on_repo_add_member_audit_entry
    (sel : ('a, Types.repo_add_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoAddMemberAuditEntry" [ "RepoAddMemberAuditEntry" ] sel

(** [on_repo_add_topic_audit_entry sel] is [sel] on the objects of type [RepoAddTopicAuditEntry], and [None] on the others. *)
let on_repo_add_topic_audit_entry
    (sel : ('a, Types.repo_add_topic_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoAddTopicAuditEntry" [ "RepoAddTopicAuditEntry" ] sel

(** [on_repo_archived_audit_entry sel] is [sel] on the objects of type [RepoArchivedAuditEntry], and [None] on the others. *)
let on_repo_archived_audit_entry
    (sel : ('a, Types.repo_archived_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoArchivedAuditEntry" [ "RepoArchivedAuditEntry" ] sel

(** [on_repo_change_merge_setting_audit_entry sel] is [sel] on the objects of type [RepoChangeMergeSettingAuditEntry], and [None] on the others. *)
let on_repo_change_merge_setting_audit_entry
    (sel : ('a, Types.repo_change_merge_setting_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoChangeMergeSettingAuditEntry"
    [ "RepoChangeMergeSettingAuditEntry" ]
    sel

(** [on_repo_config_disable_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_disable_anonymous_git_access_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_disable_anonymous_git_access_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableAnonymousGitAccessAuditEntry"
    [ "RepoConfigDisableAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_config_disable_collaborators_only_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_disable_collaborators_only_audit_entry
    (sel :
      ('a, Types.repo_config_disable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableCollaboratorsOnlyAuditEntry"
    [ "RepoConfigDisableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_disable_contributors_only_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableContributorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_disable_contributors_only_audit_entry
    (sel :
      ('a, Types.repo_config_disable_contributors_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableContributorsOnlyAuditEntry"
    [ "RepoConfigDisableContributorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_disable_sockpuppet_disallowed_audit_entry sel] is [sel] on the objects of type [RepoConfigDisableSockpuppetDisallowedAuditEntry], and [None] on the others. *)
let on_repo_config_disable_sockpuppet_disallowed_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_disable_sockpuppet_disallowed_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigDisableSockpuppetDisallowedAuditEntry"
    [ "RepoConfigDisableSockpuppetDisallowedAuditEntry" ]
    sel

(** [on_repo_config_enable_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_enable_anonymous_git_access_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_enable_anonymous_git_access_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableAnonymousGitAccessAuditEntry"
    [ "RepoConfigEnableAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_config_enable_collaborators_only_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableCollaboratorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_enable_collaborators_only_audit_entry
    (sel :
      ('a, Types.repo_config_enable_collaborators_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableCollaboratorsOnlyAuditEntry"
    [ "RepoConfigEnableCollaboratorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_enable_contributors_only_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableContributorsOnlyAuditEntry], and [None] on the others. *)
let on_repo_config_enable_contributors_only_audit_entry
    (sel :
      ('a, Types.repo_config_enable_contributors_only_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableContributorsOnlyAuditEntry"
    [ "RepoConfigEnableContributorsOnlyAuditEntry" ]
    sel

(** [on_repo_config_enable_sockpuppet_disallowed_audit_entry sel] is [sel] on the objects of type [RepoConfigEnableSockpuppetDisallowedAuditEntry], and [None] on the others. *)
let on_repo_config_enable_sockpuppet_disallowed_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_enable_sockpuppet_disallowed_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigEnableSockpuppetDisallowedAuditEntry"
    [ "RepoConfigEnableSockpuppetDisallowedAuditEntry" ]
    sel

(** [on_repo_config_lock_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigLockAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_lock_anonymous_git_access_audit_entry
    (sel :
      ('a, Types.repo_config_lock_anonymous_git_access_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepoConfigLockAnonymousGitAccessAuditEntry"
    [ "RepoConfigLockAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_config_unlock_anonymous_git_access_audit_entry sel] is [sel] on the objects of type [RepoConfigUnlockAnonymousGitAccessAuditEntry], and [None] on the others. *)
let on_repo_config_unlock_anonymous_git_access_audit_entry
    (sel :
      ( 'a,
        Types.repo_config_unlock_anonymous_git_access_audit_entry )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "RepoConfigUnlockAnonymousGitAccessAuditEntry"
    [ "RepoConfigUnlockAnonymousGitAccessAuditEntry" ]
    sel

(** [on_repo_create_audit_entry sel] is [sel] on the objects of type [RepoCreateAuditEntry], and [None] on the others. *)
let on_repo_create_audit_entry
    (sel : ('a, Types.repo_create_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoCreateAuditEntry" [ "RepoCreateAuditEntry" ] sel

(** [on_repo_destroy_audit_entry sel] is [sel] on the objects of type [RepoDestroyAuditEntry], and [None] on the others. *)
let on_repo_destroy_audit_entry
    (sel : ('a, Types.repo_destroy_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoDestroyAuditEntry" [ "RepoDestroyAuditEntry" ] sel

(** [on_repo_remove_member_audit_entry sel] is [sel] on the objects of type [RepoRemoveMemberAuditEntry], and [None] on the others. *)
let on_repo_remove_member_audit_entry
    (sel : ('a, Types.repo_remove_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoRemoveMemberAuditEntry" [ "RepoRemoveMemberAuditEntry" ] sel

(** [on_repo_remove_topic_audit_entry sel] is [sel] on the objects of type [RepoRemoveTopicAuditEntry], and [None] on the others. *)
let on_repo_remove_topic_audit_entry
    (sel : ('a, Types.repo_remove_topic_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoRemoveTopicAuditEntry" [ "RepoRemoveTopicAuditEntry" ] sel

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

(** [on_repository_custom_property sel] is [sel] on the objects of type [RepositoryCustomProperty], and [None] on the others. *)
let on_repository_custom_property
    (sel : ('a, Types.repository_custom_property) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryCustomProperty" [ "RepositoryCustomProperty" ] sel

(** [on_repository_invitation sel] is [sel] on the objects of type [RepositoryInvitation], and [None] on the others. *)
let on_repository_invitation
    (sel : ('a, Types.repository_invitation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryInvitation" [ "RepositoryInvitation" ] sel

(** [on_repository_migration sel] is [sel] on the objects of type [RepositoryMigration], and [None] on the others. *)
let on_repository_migration (sel : ('a, Types.repository_migration) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepositoryMigration" [ "RepositoryMigration" ] sel

(** [on_repository_rule sel] is [sel] on the objects of type [RepositoryRule], and [None] on the others. *)
let on_repository_rule (sel : ('a, Types.repository_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryRule" [ "RepositoryRule" ] sel

(** [on_repository_ruleset sel] is [sel] on the objects of type [RepositoryRuleset], and [None] on the others. *)
let on_repository_ruleset (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryRuleset" [ "RepositoryRuleset" ] sel

(** [on_repository_ruleset_bypass_actor sel] is [sel] on the objects of type [RepositoryRulesetBypassActor], and [None] on the others. *)
let on_repository_ruleset_bypass_actor
    (sel : ('a, Types.repository_ruleset_bypass_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryRulesetBypassActor" [ "RepositoryRulesetBypassActor" ] sel

(** [on_repository_topic sel] is [sel] on the objects of type [RepositoryTopic], and [None] on the others. *)
let on_repository_topic (sel : ('a, Types.repository_topic) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryTopic" [ "RepositoryTopic" ] sel

(** [on_repository_visibility_change_disable_audit_entry sel] is [sel] on the objects of type [RepositoryVisibilityChangeDisableAuditEntry], and [None] on the others. *)
let on_repository_visibility_change_disable_audit_entry
    (sel :
      ('a, Types.repository_visibility_change_disable_audit_entry) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepositoryVisibilityChangeDisableAuditEntry"
    [ "RepositoryVisibilityChangeDisableAuditEntry" ]
    sel

(** [on_repository_visibility_change_enable_audit_entry sel] is [sel] on the objects of type [RepositoryVisibilityChangeEnableAuditEntry], and [None] on the others. *)
let on_repository_visibility_change_enable_audit_entry
    (sel :
      ('a, Types.repository_visibility_change_enable_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryVisibilityChangeEnableAuditEntry"
    [ "RepositoryVisibilityChangeEnableAuditEntry" ]
    sel

(** [on_repository_vulnerability_alert sel] is [sel] on the objects of type [RepositoryVulnerabilityAlert], and [None] on the others. *)
let on_repository_vulnerability_alert
    (sel : ('a, Types.repository_vulnerability_alert) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryVulnerabilityAlert" [ "RepositoryVulnerabilityAlert" ] sel

(** [on_review_dismissal_allowance sel] is [sel] on the objects of type [ReviewDismissalAllowance], and [None] on the others. *)
let on_review_dismissal_allowance
    (sel : ('a, Types.review_dismissal_allowance) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewDismissalAllowance" [ "ReviewDismissalAllowance" ] sel

(** [on_review_dismissed_event sel] is [sel] on the objects of type [ReviewDismissedEvent], and [None] on the others. *)
let on_review_dismissed_event
    (sel : ('a, Types.review_dismissed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewDismissedEvent" [ "ReviewDismissedEvent" ] sel

(** [on_review_request sel] is [sel] on the objects of type [ReviewRequest], and [None] on the others. *)
let on_review_request (sel : ('a, Types.review_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewRequest" [ "ReviewRequest" ] sel

(** [on_review_request_removed_event sel] is [sel] on the objects of type [ReviewRequestRemovedEvent], and [None] on the others. *)
let on_review_request_removed_event
    (sel : ('a, Types.review_request_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewRequestRemovedEvent" [ "ReviewRequestRemovedEvent" ] sel

(** [on_review_requested_event sel] is [sel] on the objects of type [ReviewRequestedEvent], and [None] on the others. *)
let on_review_requested_event
    (sel : ('a, Types.review_requested_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewRequestedEvent" [ "ReviewRequestedEvent" ] sel

(** [on_saved_reply sel] is [sel] on the objects of type [SavedReply], and [None] on the others. *)
let on_saved_reply (sel : ('a, Types.saved_reply) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SavedReply" [ "SavedReply" ] sel

(** [on_security_advisory sel] is [sel] on the objects of type [SecurityAdvisory], and [None] on the others. *)
let on_security_advisory (sel : ('a, Types.security_advisory) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SecurityAdvisory" [ "SecurityAdvisory" ] sel

(** [on_sponsors_activity sel] is [sel] on the objects of type [SponsorsActivity], and [None] on the others. *)
let on_sponsors_activity (sel : ('a, Types.sponsors_activity) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SponsorsActivity" [ "SponsorsActivity" ] sel

(** [on_sponsors_listing sel] is [sel] on the objects of type [SponsorsListing], and [None] on the others. *)
let on_sponsors_listing (sel : ('a, Types.sponsors_listing) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SponsorsListing" [ "SponsorsListing" ] sel

(** [on_sponsors_listing_featured_item sel] is [sel] on the objects of type [SponsorsListingFeaturedItem], and [None] on the others. *)
let on_sponsors_listing_featured_item
    (sel : ('a, Types.sponsors_listing_featured_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SponsorsListingFeaturedItem" [ "SponsorsListingFeaturedItem" ] sel

(** [on_sponsors_tier sel] is [sel] on the objects of type [SponsorsTier], and [None] on the others. *)
let on_sponsors_tier (sel : ('a, Types.sponsors_tier) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SponsorsTier" [ "SponsorsTier" ] sel

(** [on_sponsorship sel] is [sel] on the objects of type [Sponsorship], and [None] on the others. *)
let on_sponsorship (sel : ('a, Types.sponsorship) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Sponsorship" [ "Sponsorship" ] sel

(** [on_sponsorship_newsletter sel] is [sel] on the objects of type [SponsorshipNewsletter], and [None] on the others. *)
let on_sponsorship_newsletter
    (sel : ('a, Types.sponsorship_newsletter) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SponsorshipNewsletter" [ "SponsorshipNewsletter" ] sel

(** [on_status sel] is [sel] on the objects of type [Status], and [None] on the others. *)
let on_status (sel : ('a, Types.status) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Status" [ "Status" ] sel

(** [on_status_check_rollup sel] is [sel] on the objects of type [StatusCheckRollup], and [None] on the others. *)
let on_status_check_rollup (sel : ('a, Types.status_check_rollup) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "StatusCheckRollup" [ "StatusCheckRollup" ] sel

(** [on_status_context sel] is [sel] on the objects of type [StatusContext], and [None] on the others. *)
let on_status_context (sel : ('a, Types.status_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "StatusContext" [ "StatusContext" ] sel

(** [on_sub_issue_added_event sel] is [sel] on the objects of type [SubIssueAddedEvent], and [None] on the others. *)
let on_sub_issue_added_event
    (sel : ('a, Types.sub_issue_added_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubIssueAddedEvent" [ "SubIssueAddedEvent" ] sel

(** [on_sub_issue_removed_event sel] is [sel] on the objects of type [SubIssueRemovedEvent], and [None] on the others. *)
let on_sub_issue_removed_event
    (sel : ('a, Types.sub_issue_removed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubIssueRemovedEvent" [ "SubIssueRemovedEvent" ] sel

(** [on_subscribed_event sel] is [sel] on the objects of type [SubscribedEvent], and [None] on the others. *)
let on_subscribed_event (sel : ('a, Types.subscribed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribedEvent" [ "SubscribedEvent" ] sel

(** [on_team sel] is [sel] on the objects of type [Team], and [None] on the others. *)
let on_team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.on "Team" [ "Team" ] sel

(** [on_team_add_member_audit_entry sel] is [sel] on the objects of type [TeamAddMemberAuditEntry], and [None] on the others. *)
let on_team_add_member_audit_entry
    (sel : ('a, Types.team_add_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAddMemberAuditEntry" [ "TeamAddMemberAuditEntry" ] sel

(** [on_team_add_repository_audit_entry sel] is [sel] on the objects of type [TeamAddRepositoryAuditEntry], and [None] on the others. *)
let on_team_add_repository_audit_entry
    (sel : ('a, Types.team_add_repository_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAddRepositoryAuditEntry" [ "TeamAddRepositoryAuditEntry" ] sel

(** [on_team_change_parent_team_audit_entry sel] is [sel] on the objects of type [TeamChangeParentTeamAuditEntry], and [None] on the others. *)
let on_team_change_parent_team_audit_entry
    (sel : ('a, Types.team_change_parent_team_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamChangeParentTeamAuditEntry"
    [ "TeamChangeParentTeamAuditEntry" ]
    sel

(** [on_team_remove_member_audit_entry sel] is [sel] on the objects of type [TeamRemoveMemberAuditEntry], and [None] on the others. *)
let on_team_remove_member_audit_entry
    (sel : ('a, Types.team_remove_member_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamRemoveMemberAuditEntry" [ "TeamRemoveMemberAuditEntry" ] sel

(** [on_team_remove_repository_audit_entry sel] is [sel] on the objects of type [TeamRemoveRepositoryAuditEntry], and [None] on the others. *)
let on_team_remove_repository_audit_entry
    (sel : ('a, Types.team_remove_repository_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamRemoveRepositoryAuditEntry"
    [ "TeamRemoveRepositoryAuditEntry" ]
    sel

(** [on_topic sel] is [sel] on the objects of type [Topic], and [None] on the others. *)
let on_topic (sel : ('a, Types.topic) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Topic" [ "Topic" ] sel

(** [on_transferred_event sel] is [sel] on the objects of type [TransferredEvent], and [None] on the others. *)
let on_transferred_event (sel : ('a, Types.transferred_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TransferredEvent" [ "TransferredEvent" ] sel

(** [on_tree sel] is [sel] on the objects of type [Tree], and [None] on the others. *)
let on_tree (sel : ('a, Types.tree) Selection.t) : ('a option, t) Selection.t =
  Field.on "Tree" [ "Tree" ] sel

(** [on_unassigned_event sel] is [sel] on the objects of type [UnassignedEvent], and [None] on the others. *)
let on_unassigned_event (sel : ('a, Types.unassigned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnassignedEvent" [ "UnassignedEvent" ] sel

(** [on_unlabeled_event sel] is [sel] on the objects of type [UnlabeledEvent], and [None] on the others. *)
let on_unlabeled_event (sel : ('a, Types.unlabeled_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnlabeledEvent" [ "UnlabeledEvent" ] sel

(** [on_unlocked_event sel] is [sel] on the objects of type [UnlockedEvent], and [None] on the others. *)
let on_unlocked_event (sel : ('a, Types.unlocked_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnlockedEvent" [ "UnlockedEvent" ] sel

(** [on_unmarked_as_duplicate_event sel] is [sel] on the objects of type [UnmarkedAsDuplicateEvent], and [None] on the others. *)
let on_unmarked_as_duplicate_event
    (sel : ('a, Types.unmarked_as_duplicate_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnmarkedAsDuplicateEvent" [ "UnmarkedAsDuplicateEvent" ] sel

(** [on_unpinned_event sel] is [sel] on the objects of type [UnpinnedEvent], and [None] on the others. *)
let on_unpinned_event (sel : ('a, Types.unpinned_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnpinnedEvent" [ "UnpinnedEvent" ] sel

(** [on_unsubscribed_event sel] is [sel] on the objects of type [UnsubscribedEvent], and [None] on the others. *)
let on_unsubscribed_event (sel : ('a, Types.unsubscribed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnsubscribedEvent" [ "UnsubscribedEvent" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

(** [on_user_blocked_event sel] is [sel] on the objects of type [UserBlockedEvent], and [None] on the others. *)
let on_user_blocked_event (sel : ('a, Types.user_blocked_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UserBlockedEvent" [ "UserBlockedEvent" ] sel

(** [on_user_content_edit sel] is [sel] on the objects of type [UserContentEdit], and [None] on the others. *)
let on_user_content_edit (sel : ('a, Types.user_content_edit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UserContentEdit" [ "UserContentEdit" ] sel

(** [on_user_list sel] is [sel] on the objects of type [UserList], and [None] on the others. *)
let on_user_list (sel : ('a, Types.user_list) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UserList" [ "UserList" ] sel

(** [on_user_namespace_repository sel] is [sel] on the objects of type [UserNamespaceRepository], and [None] on the others. *)
let on_user_namespace_repository
    (sel : ('a, Types.user_namespace_repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UserNamespaceRepository" [ "UserNamespaceRepository" ] sel

(** [on_user_status sel] is [sel] on the objects of type [UserStatus], and [None] on the others. *)
let on_user_status (sel : ('a, Types.user_status) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UserStatus" [ "UserStatus" ] sel

(** [on_verifiable_domain sel] is [sel] on the objects of type [VerifiableDomain], and [None] on the others. *)
let on_verifiable_domain (sel : ('a, Types.verifiable_domain) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "VerifiableDomain" [ "VerifiableDomain" ] sel

(** [on_workflow sel] is [sel] on the objects of type [Workflow], and [None] on the others. *)
let on_workflow (sel : ('a, Types.workflow) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Workflow" [ "Workflow" ] sel

(** [on_workflow_run sel] is [sel] on the objects of type [WorkflowRun], and [None] on the others. *)
let on_workflow_run (sel : ('a, Types.workflow_run) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "WorkflowRun" [ "WorkflowRun" ] sel

(** [on_workflow_run_file sel] is [sel] on the objects of type [WorkflowRunFile], and [None] on the others. *)
let on_workflow_run_file (sel : ('a, Types.workflow_run_file) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "WorkflowRunFile" [ "WorkflowRunFile" ] sel

(** [on_actor sel] is [sel] on the objects that implement [Actor], and [None] on the others. *)
let on_actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Actor"
    [ "Bot"; "EnterpriseUserAccount"; "Mannequin"; "Organization"; "User" ]
    sel

(** [on_agentic sel] is [sel] on the objects that implement [Agentic], and [None] on the others. *)
let on_agentic (sel : ('a, Types.agentic) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Agentic" [ "User" ] sel

(** [on_assignable sel] is [sel] on the objects that implement [Assignable], and [None] on the others. *)
let on_assignable (sel : ('a, Types.assignable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Assignable" [ "Issue"; "PullRequest" ] sel

(** [on_audit_entry sel] is [sel] on the objects that implement [AuditEntry], and [None] on the others. *)
let on_audit_entry (sel : ('a, Types.audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AuditEntry"
    [
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "OauthApplicationCreateAuditEntry";
      "OrgAddBillingManagerAuditEntry";
      "OrgAddMemberAuditEntry";
      "OrgBlockUserAuditEntry";
      "OrgConfigDisableCollaboratorsOnlyAuditEntry";
      "OrgConfigEnableCollaboratorsOnlyAuditEntry";
      "OrgCreateAuditEntry";
      "OrgDisableOauthAppRestrictionsAuditEntry";
      "OrgDisableSamlAuditEntry";
      "OrgDisableTwoFactorRequirementAuditEntry";
      "OrgEnableOauthAppRestrictionsAuditEntry";
      "OrgEnableSamlAuditEntry";
      "OrgEnableTwoFactorRequirementAuditEntry";
      "OrgInviteMemberAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
      "OrgRemoveBillingManagerAuditEntry";
      "OrgRemoveMemberAuditEntry";
      "OrgRemoveOutsideCollaboratorAuditEntry";
      "OrgRestoreMemberAuditEntry";
      "OrgUnblockUserAuditEntry";
      "OrgUpdateDefaultRepositoryPermissionAuditEntry";
      "OrgUpdateMemberAuditEntry";
      "OrgUpdateMemberRepositoryCreationPermissionAuditEntry";
      "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry";
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepoAccessAuditEntry";
      "RepoAddMemberAuditEntry";
      "RepoAddTopicAuditEntry";
      "RepoArchivedAuditEntry";
      "RepoChangeMergeSettingAuditEntry";
      "RepoConfigDisableAnonymousGitAccessAuditEntry";
      "RepoConfigDisableCollaboratorsOnlyAuditEntry";
      "RepoConfigDisableContributorsOnlyAuditEntry";
      "RepoConfigDisableSockpuppetDisallowedAuditEntry";
      "RepoConfigEnableAnonymousGitAccessAuditEntry";
      "RepoConfigEnableCollaboratorsOnlyAuditEntry";
      "RepoConfigEnableContributorsOnlyAuditEntry";
      "RepoConfigEnableSockpuppetDisallowedAuditEntry";
      "RepoConfigLockAnonymousGitAccessAuditEntry";
      "RepoConfigUnlockAnonymousGitAccessAuditEntry";
      "RepoCreateAuditEntry";
      "RepoDestroyAuditEntry";
      "RepoRemoveMemberAuditEntry";
      "RepoRemoveTopicAuditEntry";
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_closable sel] is [sel] on the objects that implement [Closable], and [None] on the others. *)
let on_closable (sel : ('a, Types.closable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Closable"
    [
      "Discussion"; "Issue"; "Milestone"; "Project"; "ProjectV2"; "PullRequest";
    ]
    sel

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment"
    [
      "CommitComment";
      "Discussion";
      "DiscussionComment";
      "GistComment";
      "Issue";
      "IssueComment";
      "PullRequest";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable"
    [
      "CommitComment";
      "Discussion";
      "DiscussionComment";
      "GistComment";
      "Issue";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_enterprise_audit_entry_data sel] is [sel] on the objects that implement [EnterpriseAuditEntryData], and [None] on the others. *)
let on_enterprise_audit_entry_data
    (sel : ('a, Types.enterprise_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseAuditEntryData"
    [
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
    ]
    sel

(** [on_git_object sel] is [sel] on the objects that implement [GitObject], and [None] on the others. *)
let on_git_object (sel : ('a, Types.git_object) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GitObject" [ "Blob"; "Commit"; "Tree" ] sel

(** [on_issue_field_common sel] is [sel] on the objects that implement [IssueFieldCommon], and [None] on the others. *)
let on_issue_field_common (sel : ('a, Types.issue_field_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldCommon"
    [
      "IssueFieldDate";
      "IssueFieldMultiSelect";
      "IssueFieldNumber";
      "IssueFieldSingleSelect";
      "IssueFieldText";
    ]
    sel

(** [on_issue_field_value_common sel] is [sel] on the objects that implement [IssueFieldValueCommon], and [None] on the others. *)
let on_issue_field_value_common
    (sel : ('a, Types.issue_field_value_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueFieldValueCommon"
    [
      "IssueFieldDateValue";
      "IssueFieldMultiSelectValue";
      "IssueFieldNumberValue";
      "IssueFieldSingleSelectValue";
      "IssueFieldTextValue";
    ]
    sel

(** [on_labelable sel] is [sel] on the objects that implement [Labelable], and [None] on the others. *)
let on_labelable (sel : ('a, Types.labelable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Labelable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_lockable sel] is [sel] on the objects that implement [Lockable], and [None] on the others. *)
let on_lockable (sel : ('a, Types.lockable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Lockable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_member_statusable sel] is [sel] on the objects that implement [MemberStatusable], and [None] on the others. *)
let on_member_statusable (sel : ('a, Types.member_statusable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberStatusable" [ "Organization"; "Team" ] sel

(** [on_migration sel] is [sel] on the objects that implement [Migration], and [None] on the others. *)
let on_migration (sel : ('a, Types.migration) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Migration" [ "RepositoryMigration" ] sel

(** [on_minimizable sel] is [sel] on the objects that implement [Minimizable], and [None] on the others. *)
let on_minimizable (sel : ('a, Types.minimizable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Minimizable"
    [
      "CommitComment";
      "DiscussionComment";
      "GistComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "AddedToMergeQueueEvent";
      "AddedToProjectEvent";
      "AddedToProjectV2Event";
      "AddedToStackEvent";
      "App";
      "AssignedEvent";
      "AutoMergeDisabledEvent";
      "AutoMergeEnabledEvent";
      "AutoRebaseEnabledEvent";
      "AutoSquashEnabledEvent";
      "AutomaticBaseChangeFailedEvent";
      "AutomaticBaseChangeSucceededEvent";
      "BaseRefChangedEvent";
      "BaseRefDeletedEvent";
      "BaseRefForcePushedEvent";
      "Blob";
      "BlockedByAddedEvent";
      "BlockedByRemovedEvent";
      "BlockingAddedEvent";
      "BlockingRemovedEvent";
      "Bot";
      "BranchProtectionRule";
      "BypassForcePushAllowance";
      "BypassPullRequestAllowance";
      "CWE";
      "CheckRun";
      "CheckSuite";
      "ClosedEvent";
      "CodeOfConduct";
      "CommentDeletedEvent";
      "Commit";
      "CommitComment";
      "CommitCommentThread";
      "Comparison";
      "ConnectedEvent";
      "ConvertToDraftEvent";
      "ConvertedFromDraftEvent";
      "ConvertedNoteToIssueEvent";
      "ConvertedToDiscussionEvent";
      "CrossReferencedEvent";
      "DemilestonedEvent";
      "DependencyGraphManifest";
      "DeployKey";
      "DeployedEvent";
      "Deployment";
      "DeploymentEnvironmentChangedEvent";
      "DeploymentReview";
      "DeploymentStatus";
      "DisconnectedEvent";
      "Discussion";
      "DiscussionCategory";
      "DiscussionComment";
      "DiscussionPoll";
      "DiscussionPollOption";
      "DraftIssue";
      "Enterprise";
      "EnterpriseAdministratorInvitation";
      "EnterpriseIdentityProvider";
      "EnterpriseMemberInvitation";
      "EnterpriseRepositoryInfo";
      "EnterpriseServerInstallation";
      "EnterpriseServerUserAccount";
      "EnterpriseServerUserAccountEmail";
      "EnterpriseServerUserAccountsUpload";
      "EnterpriseTeam";
      "EnterpriseUserAccount";
      "Environment";
      "ExternalIdentity";
      "Gist";
      "GistComment";
      "HeadRefDeletedEvent";
      "HeadRefForcePushedEvent";
      "HeadRefRestoredEvent";
      "IpAllowListEntry";
      "Issue";
      "IssueComment";
      "IssueCommentPinnedEvent";
      "IssueCommentUnpinnedEvent";
      "IssueFieldAddedEvent";
      "IssueFieldChangedEvent";
      "IssueFieldDate";
      "IssueFieldDateValue";
      "IssueFieldMultiSelect";
      "IssueFieldMultiSelectValue";
      "IssueFieldNumber";
      "IssueFieldNumberValue";
      "IssueFieldRemovedEvent";
      "IssueFieldSingleSelect";
      "IssueFieldSingleSelectOption";
      "IssueFieldSingleSelectValue";
      "IssueFieldText";
      "IssueFieldTextValue";
      "IssueType";
      "IssueTypeAddedEvent";
      "IssueTypeChangedEvent";
      "IssueTypeRemovedEvent";
      "Label";
      "LabeledEvent";
      "Language";
      "License";
      "LinkedBranch";
      "LockedEvent";
      "Mannequin";
      "MarkedAsDuplicateEvent";
      "MarketplaceCategory";
      "MarketplaceListing";
      "MemberFeatureRequestNotification";
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "MentionedEvent";
      "MergeQueue";
      "MergeQueueEntry";
      "MergedEvent";
      "MigrationSource";
      "Milestone";
      "MilestonedEvent";
      "MovedColumnsInProjectEvent";
      "OIDCProvider";
      "OauthApplicationCreateAuditEntry";
      "OrgAddBillingManagerAuditEntry";
      "OrgAddMemberAuditEntry";
      "OrgBlockUserAuditEntry";
      "OrgConfigDisableCollaboratorsOnlyAuditEntry";
      "OrgConfigEnableCollaboratorsOnlyAuditEntry";
      "OrgCreateAuditEntry";
      "OrgDisableOauthAppRestrictionsAuditEntry";
      "OrgDisableSamlAuditEntry";
      "OrgDisableTwoFactorRequirementAuditEntry";
      "OrgEnableOauthAppRestrictionsAuditEntry";
      "OrgEnableSamlAuditEntry";
      "OrgEnableTwoFactorRequirementAuditEntry";
      "OrgInviteMemberAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
      "OrgRemoveBillingManagerAuditEntry";
      "OrgRemoveMemberAuditEntry";
      "OrgRemoveOutsideCollaboratorAuditEntry";
      "OrgRestoreMemberAuditEntry";
      "OrgUnblockUserAuditEntry";
      "OrgUpdateDefaultRepositoryPermissionAuditEntry";
      "OrgUpdateMemberAuditEntry";
      "OrgUpdateMemberRepositoryCreationPermissionAuditEntry";
      "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry";
      "Organization";
      "OrganizationIdentityProvider";
      "OrganizationInvitation";
      "Package";
      "PackageFile";
      "PackageTag";
      "PackageVersion";
      "ParentIssueAddedEvent";
      "ParentIssueRemovedEvent";
      "PendingAssigneeSuggestion";
      "PendingCloseSuggestion";
      "PendingFieldSuggestion";
      "PendingLabelSuggestion";
      "PendingTypeSuggestion";
      "PinnedDiscussion";
      "PinnedEnvironment";
      "PinnedEvent";
      "PinnedIssue";
      "PinnedIssueComment";
      "PlanningStatus";
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "Project";
      "ProjectCard";
      "ProjectColumn";
      "ProjectV2";
      "ProjectV2Field";
      "ProjectV2Item";
      "ProjectV2ItemFieldDateValue";
      "ProjectV2ItemFieldIterationValue";
      "ProjectV2ItemFieldMultiSelectValue";
      "ProjectV2ItemFieldNumberValue";
      "ProjectV2ItemFieldSingleSelectValue";
      "ProjectV2ItemFieldTextValue";
      "ProjectV2ItemStatusChangedEvent";
      "ProjectV2IterationField";
      "ProjectV2MultiSelectField";
      "ProjectV2SingleSelectField";
      "ProjectV2StatusUpdate";
      "ProjectV2View";
      "ProjectV2Workflow";
      "PublicKey";
      "PullRequest";
      "PullRequestCommit";
      "PullRequestCommitCommentThread";
      "PullRequestReview";
      "PullRequestReviewComment";
      "PullRequestReviewThread";
      "PullRequestStack";
      "PullRequestStackEntry";
      "PullRequestThread";
      "Push";
      "PushAllowance";
      "Query";
      "Reaction";
      "ReadyForReviewEvent";
      "Ref";
      "ReferencedEvent";
      "Release";
      "ReleaseAsset";
      "RemovedFromMergeQueueEvent";
      "RemovedFromProjectEvent";
      "RemovedFromProjectV2Event";
      "RemovedFromStackEvent";
      "RenamedTitleEvent";
      "ReopenedEvent";
      "RepoAccessAuditEntry";
      "RepoAddMemberAuditEntry";
      "RepoAddTopicAuditEntry";
      "RepoArchivedAuditEntry";
      "RepoChangeMergeSettingAuditEntry";
      "RepoConfigDisableAnonymousGitAccessAuditEntry";
      "RepoConfigDisableCollaboratorsOnlyAuditEntry";
      "RepoConfigDisableContributorsOnlyAuditEntry";
      "RepoConfigDisableSockpuppetDisallowedAuditEntry";
      "RepoConfigEnableAnonymousGitAccessAuditEntry";
      "RepoConfigEnableCollaboratorsOnlyAuditEntry";
      "RepoConfigEnableContributorsOnlyAuditEntry";
      "RepoConfigEnableSockpuppetDisallowedAuditEntry";
      "RepoConfigLockAnonymousGitAccessAuditEntry";
      "RepoConfigUnlockAnonymousGitAccessAuditEntry";
      "RepoCreateAuditEntry";
      "RepoDestroyAuditEntry";
      "RepoRemoveMemberAuditEntry";
      "RepoRemoveTopicAuditEntry";
      "Repository";
      "RepositoryCustomProperty";
      "RepositoryInvitation";
      "RepositoryMigration";
      "RepositoryRule";
      "RepositoryRuleset";
      "RepositoryRulesetBypassActor";
      "RepositoryTopic";
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
      "RepositoryVulnerabilityAlert";
      "ReviewDismissalAllowance";
      "ReviewDismissedEvent";
      "ReviewRequest";
      "ReviewRequestRemovedEvent";
      "ReviewRequestedEvent";
      "SavedReply";
      "SecurityAdvisory";
      "SponsorsActivity";
      "SponsorsListing";
      "SponsorsListingFeaturedItem";
      "SponsorsTier";
      "Sponsorship";
      "SponsorshipNewsletter";
      "Status";
      "StatusCheckRollup";
      "StatusContext";
      "SubIssueAddedEvent";
      "SubIssueRemovedEvent";
      "SubscribedEvent";
      "Team";
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
      "Topic";
      "TransferredEvent";
      "Tree";
      "UnassignedEvent";
      "UnlabeledEvent";
      "UnlockedEvent";
      "UnmarkedAsDuplicateEvent";
      "UnpinnedEvent";
      "UnsubscribedEvent";
      "User";
      "UserBlockedEvent";
      "UserContentEdit";
      "UserList";
      "UserNamespaceRepository";
      "UserStatus";
      "VerifiableDomain";
      "Workflow";
      "WorkflowRun";
      "WorkflowRunFile";
    ]
    sel

(** [on_oauth_application_audit_entry_data sel] is [sel] on the objects that implement [OauthApplicationAuditEntryData], and [None] on the others. *)
let on_oauth_application_audit_entry_data
    (sel : ('a, Types.oauth_application_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OauthApplicationAuditEntryData"
    [
      "OauthApplicationCreateAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
    ]
    sel

(** [on_organization_audit_entry_data sel] is [sel] on the objects that implement [OrganizationAuditEntryData], and [None] on the others. *)
let on_organization_audit_entry_data
    (sel : ('a, Types.organization_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationAuditEntryData"
    [
      "MembersCanDeleteReposClearAuditEntry";
      "MembersCanDeleteReposDisableAuditEntry";
      "MembersCanDeleteReposEnableAuditEntry";
      "OauthApplicationCreateAuditEntry";
      "OrgAddBillingManagerAuditEntry";
      "OrgAddMemberAuditEntry";
      "OrgBlockUserAuditEntry";
      "OrgConfigDisableCollaboratorsOnlyAuditEntry";
      "OrgConfigEnableCollaboratorsOnlyAuditEntry";
      "OrgCreateAuditEntry";
      "OrgDisableOauthAppRestrictionsAuditEntry";
      "OrgDisableSamlAuditEntry";
      "OrgDisableTwoFactorRequirementAuditEntry";
      "OrgEnableOauthAppRestrictionsAuditEntry";
      "OrgEnableSamlAuditEntry";
      "OrgEnableTwoFactorRequirementAuditEntry";
      "OrgInviteMemberAuditEntry";
      "OrgInviteToBusinessAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
      "OrgRemoveBillingManagerAuditEntry";
      "OrgRemoveMemberAuditEntry";
      "OrgRemoveOutsideCollaboratorAuditEntry";
      "OrgRestoreMemberAuditEntry";
      "OrgUnblockUserAuditEntry";
      "OrgUpdateDefaultRepositoryPermissionAuditEntry";
      "OrgUpdateMemberAuditEntry";
      "OrgUpdateMemberRepositoryCreationPermissionAuditEntry";
      "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry";
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepoAccessAuditEntry";
      "RepoAddMemberAuditEntry";
      "RepoAddTopicAuditEntry";
      "RepoArchivedAuditEntry";
      "RepoChangeMergeSettingAuditEntry";
      "RepoConfigDisableAnonymousGitAccessAuditEntry";
      "RepoConfigDisableCollaboratorsOnlyAuditEntry";
      "RepoConfigDisableContributorsOnlyAuditEntry";
      "RepoConfigDisableSockpuppetDisallowedAuditEntry";
      "RepoConfigEnableAnonymousGitAccessAuditEntry";
      "RepoConfigEnableCollaboratorsOnlyAuditEntry";
      "RepoConfigEnableContributorsOnlyAuditEntry";
      "RepoConfigEnableSockpuppetDisallowedAuditEntry";
      "RepoConfigLockAnonymousGitAccessAuditEntry";
      "RepoConfigUnlockAnonymousGitAccessAuditEntry";
      "RepoCreateAuditEntry";
      "RepoDestroyAuditEntry";
      "RepoRemoveMemberAuditEntry";
      "RepoRemoveTopicAuditEntry";
      "RepositoryVisibilityChangeDisableAuditEntry";
      "RepositoryVisibilityChangeEnableAuditEntry";
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "Organization"; "Repository"; "User" ] sel

(** [on_pinnable sel] is [sel] on the objects that implement [Pinnable], and [None] on the others. *)
let on_pinnable (sel : ('a, Types.pinnable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Pinnable" [ "IssueComment" ] sel

(** [on_profile_owner sel] is [sel] on the objects that implement [ProfileOwner], and [None] on the others. *)
let on_profile_owner (sel : ('a, Types.profile_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProfileOwner" [ "Organization"; "User" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "Organization"; "Repository"; "User" ] sel

(** [on_project_v2_event sel] is [sel] on the objects that implement [ProjectV2Event], and [None] on the others. *)
let on_project_v2_event (sel : ('a, Types.project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Event"
    [
      "AddedToProjectV2Event";
      "ConvertedFromDraftEvent";
      "ProjectV2ItemStatusChangedEvent";
      "RemovedFromProjectV2Event";
    ]
    sel

(** [on_project_v2_field_common sel] is [sel] on the objects that implement [ProjectV2FieldCommon], and [None] on the others. *)
let on_project_v2_field_common
    (sel : ('a, Types.project_v2_field_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2FieldCommon"
    [
      "ProjectV2Field";
      "ProjectV2IterationField";
      "ProjectV2MultiSelectField";
      "ProjectV2SingleSelectField";
    ]
    sel

(** [on_project_v2_item_field_value_common sel] is [sel] on the objects that implement [ProjectV2ItemFieldValueCommon], and [None] on the others. *)
let on_project_v2_item_field_value_common
    (sel : ('a, Types.project_v2_item_field_value_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldValueCommon"
    [
      "ProjectV2ItemFieldDateValue";
      "ProjectV2ItemFieldIterationValue";
      "ProjectV2ItemFieldMultiSelectValue";
      "ProjectV2ItemFieldNumberValue";
      "ProjectV2ItemFieldSingleSelectValue";
      "ProjectV2ItemFieldTextValue";
    ]
    sel

(** [on_project_v2_owner sel] is [sel] on the objects that implement [ProjectV2Owner], and [None] on the others. *)
let on_project_v2_owner (sel : ('a, Types.project_v2_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Owner"
    [ "Issue"; "Organization"; "PullRequest"; "User" ]
    sel

(** [on_project_v2_recent sel] is [sel] on the objects that implement [ProjectV2Recent], and [None] on the others. *)
let on_project_v2_recent (sel : ('a, Types.project_v2_recent) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Recent" [ "Organization"; "Repository"; "User" ] sel

(** [on_reactable sel] is [sel] on the objects that implement [Reactable], and [None] on the others. *)
let on_reactable (sel : ('a, Types.reactable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Reactable"
    [
      "CommitComment";
      "Discussion";
      "DiscussionComment";
      "Issue";
      "IssueComment";
      "PullRequest";
      "PullRequestReview";
      "PullRequestReviewComment";
      "Release";
    ]
    sel

(** [on_repository_audit_entry_data sel] is [sel] on the objects that implement [RepositoryAuditEntryData], and [None] on the others. *)
let on_repository_audit_entry_data
    (sel : ('a, Types.repository_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryAuditEntryData"
    [
      "PrivateRepositoryForkingDisableAuditEntry";
      "PrivateRepositoryForkingEnableAuditEntry";
      "RepoAccessAuditEntry";
      "RepoAddMemberAuditEntry";
      "RepoAddTopicAuditEntry";
      "RepoArchivedAuditEntry";
      "RepoChangeMergeSettingAuditEntry";
      "RepoConfigDisableAnonymousGitAccessAuditEntry";
      "RepoConfigDisableCollaboratorsOnlyAuditEntry";
      "RepoConfigDisableContributorsOnlyAuditEntry";
      "RepoConfigDisableSockpuppetDisallowedAuditEntry";
      "RepoConfigEnableAnonymousGitAccessAuditEntry";
      "RepoConfigEnableCollaboratorsOnlyAuditEntry";
      "RepoConfigEnableContributorsOnlyAuditEntry";
      "RepoConfigEnableSockpuppetDisallowedAuditEntry";
      "RepoConfigLockAnonymousGitAccessAuditEntry";
      "RepoConfigUnlockAnonymousGitAccessAuditEntry";
      "RepoCreateAuditEntry";
      "RepoDestroyAuditEntry";
      "RepoRemoveMemberAuditEntry";
      "RepoRemoveTopicAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_repository_discussion_author sel] is [sel] on the objects that implement [RepositoryDiscussionAuthor], and [None] on the others. *)
let on_repository_discussion_author
    (sel : ('a, Types.repository_discussion_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionAuthor" [ "Organization"; "User" ] sel

(** [on_repository_discussion_comment_author sel] is [sel] on the objects that implement [RepositoryDiscussionCommentAuthor], and [None] on the others. *)
let on_repository_discussion_comment_author
    (sel : ('a, Types.repository_discussion_comment_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionCommentAuthor" [ "Organization"; "User" ] sel

(** [on_repository_info sel] is [sel] on the objects that implement [RepositoryInfo], and [None] on the others. *)
let on_repository_info (sel : ('a, Types.repository_info) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryInfo" [ "Repository" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode"
    [
      "CommitComment";
      "CommitCommentThread";
      "Discussion";
      "DiscussionCategory";
      "Issue";
      "IssueComment";
      "PinnedDiscussion";
      "PullRequest";
      "PullRequestCommitCommentThread";
      "PullRequestReview";
      "PullRequestReviewComment";
      "RepositoryVulnerabilityAlert";
    ]
    sel

(** [on_repository_owner sel] is [sel] on the objects that implement [RepositoryOwner], and [None] on the others. *)
let on_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryOwner" [ "Organization"; "User" ] sel

(** [on_requirable_by_pull_request sel] is [sel] on the objects that implement [RequirableByPullRequest], and [None] on the others. *)
let on_requirable_by_pull_request
    (sel : ('a, Types.requirable_by_pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RequirableByPullRequest" [ "CheckRun"; "StatusContext" ] sel

(** [on_sponsorable sel] is [sel] on the objects that implement [Sponsorable], and [None] on the others. *)
let on_sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Sponsorable" [ "Organization"; "User" ] sel

(** [on_starrable sel] is [sel] on the objects that implement [Starrable], and [None] on the others. *)
let on_starrable (sel : ('a, Types.starrable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Starrable" [ "Gist"; "Repository"; "Topic" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable"
    [ "Commit"; "Discussion"; "Issue"; "PullRequest"; "Repository"; "Team" ]
    sel

(** [on_subscribable_thread sel] is [sel] on the objects that implement [SubscribableThread], and [None] on the others. *)
let on_subscribable_thread (sel : ('a, Types.subscribable_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribableThread" [ "Issue" ] sel

(** [on_team_audit_entry_data sel] is [sel] on the objects that implement [TeamAuditEntryData], and [None] on the others. *)
let on_team_audit_entry_data
    (sel : ('a, Types.team_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamAuditEntryData"
    [
      "TeamAddMemberAuditEntry";
      "TeamAddRepositoryAuditEntry";
      "TeamChangeParentTeamAuditEntry";
      "TeamRemoveMemberAuditEntry";
      "TeamRemoveRepositoryAuditEntry";
    ]
    sel

(** [on_team_review_requestable sel] is [sel] on the objects that implement [TeamReviewRequestable], and [None] on the others. *)
let on_team_review_requestable
    (sel : ('a, Types.team_review_requestable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamReviewRequestable" [ "EnterpriseTeam"; "Team" ] sel

(** [on_topic_audit_entry_data sel] is [sel] on the objects that implement [TopicAuditEntryData], and [None] on the others. *)
let on_topic_audit_entry_data
    (sel : ('a, Types.topic_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TopicAuditEntryData"
    [ "RepoAddTopicAuditEntry"; "RepoRemoveTopicAuditEntry" ]
    sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable"
    [
      "Bot";
      "CheckRun";
      "ClosedEvent";
      "Commit";
      "ConvertToDraftEvent";
      "CrossReferencedEvent";
      "Gist";
      "Issue";
      "Mannequin";
      "MergedEvent";
      "Milestone";
      "Organization";
      "PullRequest";
      "PullRequestCommit";
      "ReadyForReviewEvent";
      "Release";
      "Repository";
      "RepositoryTopic";
      "ReviewDismissedEvent";
      "User";
      "Workflow";
      "WorkflowRun";
      "WorkflowRunFile";
    ]
    sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable"
    [
      "CommitComment";
      "Discussion";
      "DiscussionComment";
      "GistComment";
      "Issue";
      "IssueComment";
      "Project";
      "ProjectV2";
      "PullRequest";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment"
    [
      "CommitComment";
      "DiscussionComment";
      "GistComment";
      "Issue";
      "IssueComment";
      "PullRequest";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_votable sel] is [sel] on the objects that implement [Votable], and [None] on the others. *)
let on_votable (sel : ('a, Types.votable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Votable" [ "Discussion"; "DiscussionComment" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(added_to_merge_queue_event :
       ('a, Types.added_to_merge_queue_event) Selection.t option)
    ?(added_to_project_event :
       ('a, Types.added_to_project_event) Selection.t option)
    ?(added_to_project_v2_event :
       ('a, Types.added_to_project_v2_event) Selection.t option)
    ?(added_to_stack_event :
       ('a, Types.added_to_stack_event) Selection.t option)
    ?(app : ('a, Types.app) Selection.t option)
    ?(assigned_event : ('a, Types.assigned_event) Selection.t option)
    ?(auto_merge_disabled_event :
       ('a, Types.auto_merge_disabled_event) Selection.t option)
    ?(auto_merge_enabled_event :
       ('a, Types.auto_merge_enabled_event) Selection.t option)
    ?(auto_rebase_enabled_event :
       ('a, Types.auto_rebase_enabled_event) Selection.t option)
    ?(auto_squash_enabled_event :
       ('a, Types.auto_squash_enabled_event) Selection.t option)
    ?(automatic_base_change_failed_event :
       ('a, Types.automatic_base_change_failed_event) Selection.t option)
    ?(automatic_base_change_succeeded_event :
       ('a, Types.automatic_base_change_succeeded_event) Selection.t option)
    ?(base_ref_changed_event :
       ('a, Types.base_ref_changed_event) Selection.t option)
    ?(base_ref_deleted_event :
       ('a, Types.base_ref_deleted_event) Selection.t option)
    ?(base_ref_force_pushed_event :
       ('a, Types.base_ref_force_pushed_event) Selection.t option)
    ?(blob : ('a, Types.blob) Selection.t option)
    ?(blocked_by_added_event :
       ('a, Types.blocked_by_added_event) Selection.t option)
    ?(blocked_by_removed_event :
       ('a, Types.blocked_by_removed_event) Selection.t option)
    ?(blocking_added_event :
       ('a, Types.blocking_added_event) Selection.t option)
    ?(blocking_removed_event :
       ('a, Types.blocking_removed_event) Selection.t option)
    ?(bot : ('a, Types.bot) Selection.t option)
    ?(branch_protection_rule :
       ('a, Types.branch_protection_rule) Selection.t option)
    ?(bypass_force_push_allowance :
       ('a, Types.bypass_force_push_allowance) Selection.t option)
    ?(bypass_pull_request_allowance :
       ('a, Types.bypass_pull_request_allowance) Selection.t option)
    ?(cwe : ('a, Types.cwe) Selection.t option)
    ?(check_run : ('a, Types.check_run) Selection.t option)
    ?(check_suite : ('a, Types.check_suite) Selection.t option)
    ?(closed_event : ('a, Types.closed_event) Selection.t option)
    ?(code_of_conduct : ('a, Types.code_of_conduct) Selection.t option)
    ?(comment_deleted_event :
       ('a, Types.comment_deleted_event) Selection.t option)
    ?(commit : ('a, Types.commit) Selection.t option)
    ?(commit_comment : ('a, Types.commit_comment) Selection.t option)
    ?(commit_comment_thread :
       ('a, Types.commit_comment_thread) Selection.t option)
    ?(comparison : ('a, Types.comparison) Selection.t option)
    ?(connected_event : ('a, Types.connected_event) Selection.t option)
    ?(convert_to_draft_event :
       ('a, Types.convert_to_draft_event) Selection.t option)
    ?(converted_from_draft_event :
       ('a, Types.converted_from_draft_event) Selection.t option)
    ?(converted_note_to_issue_event :
       ('a, Types.converted_note_to_issue_event) Selection.t option)
    ?(converted_to_discussion_event :
       ('a, Types.converted_to_discussion_event) Selection.t option)
    ?(cross_referenced_event :
       ('a, Types.cross_referenced_event) Selection.t option)
    ?(demilestoned_event : ('a, Types.demilestoned_event) Selection.t option)
    ?(dependency_graph_manifest :
       ('a, Types.dependency_graph_manifest) Selection.t option)
    ?(deploy_key : ('a, Types.deploy_key) Selection.t option)
    ?(deployed_event : ('a, Types.deployed_event) Selection.t option)
    ?(deployment : ('a, Types.deployment) Selection.t option)
    ?(deployment_environment_changed_event :
       ('a, Types.deployment_environment_changed_event) Selection.t option)
    ?(deployment_review : ('a, Types.deployment_review) Selection.t option)
    ?(deployment_status : ('a, Types.deployment_status) Selection.t option)
    ?(disconnected_event : ('a, Types.disconnected_event) Selection.t option)
    ?(discussion : ('a, Types.discussion) Selection.t option)
    ?(discussion_category : ('a, Types.discussion_category) Selection.t option)
    ?(discussion_comment : ('a, Types.discussion_comment) Selection.t option)
    ?(discussion_poll : ('a, Types.discussion_poll) Selection.t option)
    ?(discussion_poll_option :
       ('a, Types.discussion_poll_option) Selection.t option)
    ?(draft_issue : ('a, Types.draft_issue) Selection.t option)
    ?(enterprise : ('a, Types.enterprise) Selection.t option)
    ?(enterprise_administrator_invitation :
       ('a, Types.enterprise_administrator_invitation) Selection.t option)
    ?(enterprise_identity_provider :
       ('a, Types.enterprise_identity_provider) Selection.t option)
    ?(enterprise_member_invitation :
       ('a, Types.enterprise_member_invitation) Selection.t option)
    ?(enterprise_repository_info :
       ('a, Types.enterprise_repository_info) Selection.t option)
    ?(enterprise_server_installation :
       ('a, Types.enterprise_server_installation) Selection.t option)
    ?(enterprise_server_user_account :
       ('a, Types.enterprise_server_user_account) Selection.t option)
    ?(enterprise_server_user_account_email :
       ('a, Types.enterprise_server_user_account_email) Selection.t option)
    ?(enterprise_server_user_accounts_upload :
       ('a, Types.enterprise_server_user_accounts_upload) Selection.t option)
    ?(enterprise_team : ('a, Types.enterprise_team) Selection.t option)
    ?(enterprise_user_account :
       ('a, Types.enterprise_user_account) Selection.t option)
    ?(environment : ('a, Types.environment) Selection.t option)
    ?(external_identity : ('a, Types.external_identity) Selection.t option)
    ?(gist : ('a, Types.gist) Selection.t option)
    ?(gist_comment : ('a, Types.gist_comment) Selection.t option)
    ?(head_ref_deleted_event :
       ('a, Types.head_ref_deleted_event) Selection.t option)
    ?(head_ref_force_pushed_event :
       ('a, Types.head_ref_force_pushed_event) Selection.t option)
    ?(head_ref_restored_event :
       ('a, Types.head_ref_restored_event) Selection.t option)
    ?(ip_allow_list_entry : ('a, Types.ip_allow_list_entry) Selection.t option)
    ?(issue : ('a, Types.issue) Selection.t option)
    ?(issue_comment : ('a, Types.issue_comment) Selection.t option)
    ?(issue_comment_pinned_event :
       ('a, Types.issue_comment_pinned_event) Selection.t option)
    ?(issue_comment_unpinned_event :
       ('a, Types.issue_comment_unpinned_event) Selection.t option)
    ?(issue_field_added_event :
       ('a, Types.issue_field_added_event) Selection.t option)
    ?(issue_field_changed_event :
       ('a, Types.issue_field_changed_event) Selection.t option)
    ?(issue_field_date : ('a, Types.issue_field_date) Selection.t option)
    ?(issue_field_date_value :
       ('a, Types.issue_field_date_value) Selection.t option)
    ?(issue_field_multi_select :
       ('a, Types.issue_field_multi_select) Selection.t option)
    ?(issue_field_multi_select_value :
       ('a, Types.issue_field_multi_select_value) Selection.t option)
    ?(issue_field_number : ('a, Types.issue_field_number) Selection.t option)
    ?(issue_field_number_value :
       ('a, Types.issue_field_number_value) Selection.t option)
    ?(issue_field_removed_event :
       ('a, Types.issue_field_removed_event) Selection.t option)
    ?(issue_field_single_select :
       ('a, Types.issue_field_single_select) Selection.t option)
    ?(issue_field_single_select_option :
       ('a, Types.issue_field_single_select_option) Selection.t option)
    ?(issue_field_single_select_value :
       ('a, Types.issue_field_single_select_value) Selection.t option)
    ?(issue_field_text : ('a, Types.issue_field_text) Selection.t option)
    ?(issue_field_text_value :
       ('a, Types.issue_field_text_value) Selection.t option)
    ?(issue_type : ('a, Types.issue_type) Selection.t option)
    ?(issue_type_added_event :
       ('a, Types.issue_type_added_event) Selection.t option)
    ?(issue_type_changed_event :
       ('a, Types.issue_type_changed_event) Selection.t option)
    ?(issue_type_removed_event :
       ('a, Types.issue_type_removed_event) Selection.t option)
    ?(label : ('a, Types.label) Selection.t option)
    ?(labeled_event : ('a, Types.labeled_event) Selection.t option)
    ?(language : ('a, Types.language) Selection.t option)
    ?(license : ('a, Types.license) Selection.t option)
    ?(linked_branch : ('a, Types.linked_branch) Selection.t option)
    ?(locked_event : ('a, Types.locked_event) Selection.t option)
    ?(mannequin : ('a, Types.mannequin) Selection.t option)
    ?(marked_as_duplicate_event :
       ('a, Types.marked_as_duplicate_event) Selection.t option)
    ?(marketplace_category :
       ('a, Types.marketplace_category) Selection.t option)
    ?(marketplace_listing : ('a, Types.marketplace_listing) Selection.t option)
    ?(member_feature_request_notification :
       ('a, Types.member_feature_request_notification) Selection.t option)
    ?(members_can_delete_repos_clear_audit_entry :
       ('a, Types.members_can_delete_repos_clear_audit_entry) Selection.t option)
    ?(members_can_delete_repos_disable_audit_entry :
       ('a, Types.members_can_delete_repos_disable_audit_entry) Selection.t
       option)
    ?(members_can_delete_repos_enable_audit_entry :
       ('a, Types.members_can_delete_repos_enable_audit_entry) Selection.t
       option)
    ?(mentioned_event : ('a, Types.mentioned_event) Selection.t option)
    ?(merge_queue : ('a, Types.merge_queue) Selection.t option)
    ?(merge_queue_entry : ('a, Types.merge_queue_entry) Selection.t option)
    ?(merged_event : ('a, Types.merged_event) Selection.t option)
    ?(migration_source : ('a, Types.migration_source) Selection.t option)
    ?(milestone : ('a, Types.milestone) Selection.t option)
    ?(milestoned_event : ('a, Types.milestoned_event) Selection.t option)
    ?(moved_columns_in_project_event :
       ('a, Types.moved_columns_in_project_event) Selection.t option)
    ?(oidc_provider : ('a, Types.oidc_provider) Selection.t option)
    ?(oauth_application_create_audit_entry :
       ('a, Types.oauth_application_create_audit_entry) Selection.t option)
    ?(org_add_billing_manager_audit_entry :
       ('a, Types.org_add_billing_manager_audit_entry) Selection.t option)
    ?(org_add_member_audit_entry :
       ('a, Types.org_add_member_audit_entry) Selection.t option)
    ?(org_block_user_audit_entry :
       ('a, Types.org_block_user_audit_entry) Selection.t option)
    ?(org_config_disable_collaborators_only_audit_entry :
       ('a, Types.org_config_disable_collaborators_only_audit_entry) Selection.t
       option)
    ?(org_config_enable_collaborators_only_audit_entry :
       ('a, Types.org_config_enable_collaborators_only_audit_entry) Selection.t
       option)
    ?(org_create_audit_entry :
       ('a, Types.org_create_audit_entry) Selection.t option)
    ?(org_disable_oauth_app_restrictions_audit_entry :
       ('a, Types.org_disable_oauth_app_restrictions_audit_entry) Selection.t
       option)
    ?(org_disable_saml_audit_entry :
       ('a, Types.org_disable_saml_audit_entry) Selection.t option)
    ?(org_disable_two_factor_requirement_audit_entry :
       ('a, Types.org_disable_two_factor_requirement_audit_entry) Selection.t
       option)
    ?(org_enable_oauth_app_restrictions_audit_entry :
       ('a, Types.org_enable_oauth_app_restrictions_audit_entry) Selection.t
       option)
    ?(org_enable_saml_audit_entry :
       ('a, Types.org_enable_saml_audit_entry) Selection.t option)
    ?(org_enable_two_factor_requirement_audit_entry :
       ('a, Types.org_enable_two_factor_requirement_audit_entry) Selection.t
       option)
    ?(org_invite_member_audit_entry :
       ('a, Types.org_invite_member_audit_entry) Selection.t option)
    ?(org_invite_to_business_audit_entry :
       ('a, Types.org_invite_to_business_audit_entry) Selection.t option)
    ?(org_oauth_app_access_approved_audit_entry :
       ('a, Types.org_oauth_app_access_approved_audit_entry) Selection.t option)
    ?(org_oauth_app_access_blocked_audit_entry :
       ('a, Types.org_oauth_app_access_blocked_audit_entry) Selection.t option)
    ?(org_oauth_app_access_denied_audit_entry :
       ('a, Types.org_oauth_app_access_denied_audit_entry) Selection.t option)
    ?(org_oauth_app_access_requested_audit_entry :
       ('a, Types.org_oauth_app_access_requested_audit_entry) Selection.t option)
    ?(org_oauth_app_access_unblocked_audit_entry :
       ('a, Types.org_oauth_app_access_unblocked_audit_entry) Selection.t option)
    ?(org_remove_billing_manager_audit_entry :
       ('a, Types.org_remove_billing_manager_audit_entry) Selection.t option)
    ?(org_remove_member_audit_entry :
       ('a, Types.org_remove_member_audit_entry) Selection.t option)
    ?(org_remove_outside_collaborator_audit_entry :
       ('a, Types.org_remove_outside_collaborator_audit_entry) Selection.t
       option)
    ?(org_restore_member_audit_entry :
       ('a, Types.org_restore_member_audit_entry) Selection.t option)
    ?(org_unblock_user_audit_entry :
       ('a, Types.org_unblock_user_audit_entry) Selection.t option)
    ?(org_update_default_repository_permission_audit_entry :
       ( 'a,
         Types.org_update_default_repository_permission_audit_entry )
       Selection.t
       option)
    ?(org_update_member_audit_entry :
       ('a, Types.org_update_member_audit_entry) Selection.t option)
    ?(org_update_member_repository_creation_permission_audit_entry :
       ( 'a,
         Types.org_update_member_repository_creation_permission_audit_entry )
       Selection.t
       option)
    ?(org_update_member_repository_invitation_permission_audit_entry :
       ( 'a,
         Types.org_update_member_repository_invitation_permission_audit_entry
       )
       Selection.t
       option) ?(organization : ('a, Types.organization) Selection.t option)
    ?(organization_identity_provider :
       ('a, Types.organization_identity_provider) Selection.t option)
    ?(organization_invitation :
       ('a, Types.organization_invitation) Selection.t option)
    ?(package : ('a, Types.package) Selection.t option)
    ?(package_file : ('a, Types.package_file) Selection.t option)
    ?(package_tag : ('a, Types.package_tag) Selection.t option)
    ?(package_version : ('a, Types.package_version) Selection.t option)
    ?(parent_issue_added_event :
       ('a, Types.parent_issue_added_event) Selection.t option)
    ?(parent_issue_removed_event :
       ('a, Types.parent_issue_removed_event) Selection.t option)
    ?(pending_assignee_suggestion :
       ('a, Types.pending_assignee_suggestion) Selection.t option)
    ?(pending_close_suggestion :
       ('a, Types.pending_close_suggestion) Selection.t option)
    ?(pending_field_suggestion :
       ('a, Types.pending_field_suggestion) Selection.t option)
    ?(pending_label_suggestion :
       ('a, Types.pending_label_suggestion) Selection.t option)
    ?(pending_type_suggestion :
       ('a, Types.pending_type_suggestion) Selection.t option)
    ?(pinned_discussion : ('a, Types.pinned_discussion) Selection.t option)
    ?(pinned_environment : ('a, Types.pinned_environment) Selection.t option)
    ?(pinned_event : ('a, Types.pinned_event) Selection.t option)
    ?(pinned_issue : ('a, Types.pinned_issue) Selection.t option)
    ?(pinned_issue_comment :
       ('a, Types.pinned_issue_comment) Selection.t option)
    ?(planning_status : ('a, Types.planning_status) Selection.t option)
    ?(private_repository_forking_disable_audit_entry :
       ('a, Types.private_repository_forking_disable_audit_entry) Selection.t
       option)
    ?(private_repository_forking_enable_audit_entry :
       ('a, Types.private_repository_forking_enable_audit_entry) Selection.t
       option) ?(project : ('a, Types.project) Selection.t option)
    ?(project_card : ('a, Types.project_card) Selection.t option)
    ?(project_column : ('a, Types.project_column) Selection.t option)
    ?(project_v2 : ('a, Types.project_v2) Selection.t option)
    ?(project_v2_field : ('a, Types.project_v2_field) Selection.t option)
    ?(project_v2_item : ('a, Types.project_v2_item) Selection.t option)
    ?(project_v2_item_field_date_value :
       ('a, Types.project_v2_item_field_date_value) Selection.t option)
    ?(project_v2_item_field_iteration_value :
       ('a, Types.project_v2_item_field_iteration_value) Selection.t option)
    ?(project_v2_item_field_multi_select_value :
       ('a, Types.project_v2_item_field_multi_select_value) Selection.t option)
    ?(project_v2_item_field_number_value :
       ('a, Types.project_v2_item_field_number_value) Selection.t option)
    ?(project_v2_item_field_single_select_value :
       ('a, Types.project_v2_item_field_single_select_value) Selection.t option)
    ?(project_v2_item_field_text_value :
       ('a, Types.project_v2_item_field_text_value) Selection.t option)
    ?(project_v2_item_status_changed_event :
       ('a, Types.project_v2_item_status_changed_event) Selection.t option)
    ?(project_v2_iteration_field :
       ('a, Types.project_v2_iteration_field) Selection.t option)
    ?(project_v2_multi_select_field :
       ('a, Types.project_v2_multi_select_field) Selection.t option)
    ?(project_v2_single_select_field :
       ('a, Types.project_v2_single_select_field) Selection.t option)
    ?(project_v2_status_update :
       ('a, Types.project_v2_status_update) Selection.t option)
    ?(project_v2_view : ('a, Types.project_v2_view) Selection.t option)
    ?(project_v2_workflow : ('a, Types.project_v2_workflow) Selection.t option)
    ?(public_key : ('a, Types.public_key) Selection.t option)
    ?(pull_request : ('a, Types.pull_request) Selection.t option)
    ?(pull_request_commit : ('a, Types.pull_request_commit) Selection.t option)
    ?(pull_request_commit_comment_thread :
       ('a, Types.pull_request_commit_comment_thread) Selection.t option)
    ?(pull_request_review : ('a, Types.pull_request_review) Selection.t option)
    ?(pull_request_review_comment :
       ('a, Types.pull_request_review_comment) Selection.t option)
    ?(pull_request_review_thread :
       ('a, Types.pull_request_review_thread) Selection.t option)
    ?(pull_request_stack : ('a, Types.pull_request_stack) Selection.t option)
    ?(pull_request_stack_entry :
       ('a, Types.pull_request_stack_entry) Selection.t option)
    ?(pull_request_thread : ('a, Types.pull_request_thread) Selection.t option)
    ?(push : ('a, Types.push) Selection.t option)
    ?(push_allowance : ('a, Types.push_allowance) Selection.t option)
    ?(query : ('a, Types.query) Selection.t option)
    ?(reaction : ('a, Types.reaction) Selection.t option)
    ?(ready_for_review_event :
       ('a, Types.ready_for_review_event) Selection.t option)
    ?(ref : ('a, Types.ref_2) Selection.t option)
    ?(referenced_event : ('a, Types.referenced_event) Selection.t option)
    ?(release : ('a, Types.release) Selection.t option)
    ?(release_asset : ('a, Types.release_asset) Selection.t option)
    ?(removed_from_merge_queue_event :
       ('a, Types.removed_from_merge_queue_event) Selection.t option)
    ?(removed_from_project_event :
       ('a, Types.removed_from_project_event) Selection.t option)
    ?(removed_from_project_v2_event :
       ('a, Types.removed_from_project_v2_event) Selection.t option)
    ?(removed_from_stack_event :
       ('a, Types.removed_from_stack_event) Selection.t option)
    ?(renamed_title_event : ('a, Types.renamed_title_event) Selection.t option)
    ?(reopened_event : ('a, Types.reopened_event) Selection.t option)
    ?(repo_access_audit_entry :
       ('a, Types.repo_access_audit_entry) Selection.t option)
    ?(repo_add_member_audit_entry :
       ('a, Types.repo_add_member_audit_entry) Selection.t option)
    ?(repo_add_topic_audit_entry :
       ('a, Types.repo_add_topic_audit_entry) Selection.t option)
    ?(repo_archived_audit_entry :
       ('a, Types.repo_archived_audit_entry) Selection.t option)
    ?(repo_change_merge_setting_audit_entry :
       ('a, Types.repo_change_merge_setting_audit_entry) Selection.t option)
    ?(repo_config_disable_anonymous_git_access_audit_entry :
       ( 'a,
         Types.repo_config_disable_anonymous_git_access_audit_entry )
       Selection.t
       option)
    ?(repo_config_disable_collaborators_only_audit_entry :
       ( 'a,
         Types.repo_config_disable_collaborators_only_audit_entry )
       Selection.t
       option)
    ?(repo_config_disable_contributors_only_audit_entry :
       ('a, Types.repo_config_disable_contributors_only_audit_entry) Selection.t
       option)
    ?(repo_config_disable_sockpuppet_disallowed_audit_entry :
       ( 'a,
         Types.repo_config_disable_sockpuppet_disallowed_audit_entry )
       Selection.t
       option)
    ?(repo_config_enable_anonymous_git_access_audit_entry :
       ( 'a,
         Types.repo_config_enable_anonymous_git_access_audit_entry )
       Selection.t
       option)
    ?(repo_config_enable_collaborators_only_audit_entry :
       ('a, Types.repo_config_enable_collaborators_only_audit_entry) Selection.t
       option)
    ?(repo_config_enable_contributors_only_audit_entry :
       ('a, Types.repo_config_enable_contributors_only_audit_entry) Selection.t
       option)
    ?(repo_config_enable_sockpuppet_disallowed_audit_entry :
       ( 'a,
         Types.repo_config_enable_sockpuppet_disallowed_audit_entry )
       Selection.t
       option)
    ?(repo_config_lock_anonymous_git_access_audit_entry :
       ('a, Types.repo_config_lock_anonymous_git_access_audit_entry) Selection.t
       option)
    ?(repo_config_unlock_anonymous_git_access_audit_entry :
       ( 'a,
         Types.repo_config_unlock_anonymous_git_access_audit_entry )
       Selection.t
       option)
    ?(repo_create_audit_entry :
       ('a, Types.repo_create_audit_entry) Selection.t option)
    ?(repo_destroy_audit_entry :
       ('a, Types.repo_destroy_audit_entry) Selection.t option)
    ?(repo_remove_member_audit_entry :
       ('a, Types.repo_remove_member_audit_entry) Selection.t option)
    ?(repo_remove_topic_audit_entry :
       ('a, Types.repo_remove_topic_audit_entry) Selection.t option)
    ?(repository : ('a, Types.repository) Selection.t option)
    ?(repository_custom_property :
       ('a, Types.repository_custom_property) Selection.t option)
    ?(repository_invitation :
       ('a, Types.repository_invitation) Selection.t option)
    ?(repository_migration :
       ('a, Types.repository_migration) Selection.t option)
    ?(repository_rule : ('a, Types.repository_rule) Selection.t option)
    ?(repository_ruleset : ('a, Types.repository_ruleset) Selection.t option)
    ?(repository_ruleset_bypass_actor :
       ('a, Types.repository_ruleset_bypass_actor) Selection.t option)
    ?(repository_topic : ('a, Types.repository_topic) Selection.t option)
    ?(repository_visibility_change_disable_audit_entry :
       ('a, Types.repository_visibility_change_disable_audit_entry) Selection.t
       option)
    ?(repository_visibility_change_enable_audit_entry :
       ('a, Types.repository_visibility_change_enable_audit_entry) Selection.t
       option)
    ?(repository_vulnerability_alert :
       ('a, Types.repository_vulnerability_alert) Selection.t option)
    ?(review_dismissal_allowance :
       ('a, Types.review_dismissal_allowance) Selection.t option)
    ?(review_dismissed_event :
       ('a, Types.review_dismissed_event) Selection.t option)
    ?(review_request : ('a, Types.review_request) Selection.t option)
    ?(review_request_removed_event :
       ('a, Types.review_request_removed_event) Selection.t option)
    ?(review_requested_event :
       ('a, Types.review_requested_event) Selection.t option)
    ?(saved_reply : ('a, Types.saved_reply) Selection.t option)
    ?(security_advisory : ('a, Types.security_advisory) Selection.t option)
    ?(sponsors_activity : ('a, Types.sponsors_activity) Selection.t option)
    ?(sponsors_listing : ('a, Types.sponsors_listing) Selection.t option)
    ?(sponsors_listing_featured_item :
       ('a, Types.sponsors_listing_featured_item) Selection.t option)
    ?(sponsors_tier : ('a, Types.sponsors_tier) Selection.t option)
    ?(sponsorship : ('a, Types.sponsorship) Selection.t option)
    ?(sponsorship_newsletter :
       ('a, Types.sponsorship_newsletter) Selection.t option)
    ?(status : ('a, Types.status) Selection.t option)
    ?(status_check_rollup : ('a, Types.status_check_rollup) Selection.t option)
    ?(status_context : ('a, Types.status_context) Selection.t option)
    ?(sub_issue_added_event :
       ('a, Types.sub_issue_added_event) Selection.t option)
    ?(sub_issue_removed_event :
       ('a, Types.sub_issue_removed_event) Selection.t option)
    ?(subscribed_event : ('a, Types.subscribed_event) Selection.t option)
    ?(team : ('a, Types.team) Selection.t option)
    ?(team_add_member_audit_entry :
       ('a, Types.team_add_member_audit_entry) Selection.t option)
    ?(team_add_repository_audit_entry :
       ('a, Types.team_add_repository_audit_entry) Selection.t option)
    ?(team_change_parent_team_audit_entry :
       ('a, Types.team_change_parent_team_audit_entry) Selection.t option)
    ?(team_remove_member_audit_entry :
       ('a, Types.team_remove_member_audit_entry) Selection.t option)
    ?(team_remove_repository_audit_entry :
       ('a, Types.team_remove_repository_audit_entry) Selection.t option)
    ?(topic : ('a, Types.topic) Selection.t option)
    ?(transferred_event : ('a, Types.transferred_event) Selection.t option)
    ?(tree : ('a, Types.tree) Selection.t option)
    ?(unassigned_event : ('a, Types.unassigned_event) Selection.t option)
    ?(unlabeled_event : ('a, Types.unlabeled_event) Selection.t option)
    ?(unlocked_event : ('a, Types.unlocked_event) Selection.t option)
    ?(unmarked_as_duplicate_event :
       ('a, Types.unmarked_as_duplicate_event) Selection.t option)
    ?(unpinned_event : ('a, Types.unpinned_event) Selection.t option)
    ?(unsubscribed_event : ('a, Types.unsubscribed_event) Selection.t option)
    ?(user : ('a, Types.user) Selection.t option)
    ?(user_blocked_event : ('a, Types.user_blocked_event) Selection.t option)
    ?(user_content_edit : ('a, Types.user_content_edit) Selection.t option)
    ?(user_list : ('a, Types.user_list) Selection.t option)
    ?(user_namespace_repository :
       ('a, Types.user_namespace_repository) Selection.t option)
    ?(user_status : ('a, Types.user_status) Selection.t option)
    ?(verifiable_domain : ('a, Types.verifiable_domain) Selection.t option)
    ?(workflow : ('a, Types.workflow) Selection.t option)
    ?(workflow_run : ('a, Types.workflow_run) Selection.t option)
    ?(workflow_run_file : ('a, Types.workflow_run_file) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "AddedToMergeQueueEvent" [ "AddedToMergeQueueEvent" ])
        added_to_merge_queue_event;
      Option.map
        (Field.case "AddedToProjectEvent" [ "AddedToProjectEvent" ])
        added_to_project_event;
      Option.map
        (Field.case "AddedToProjectV2Event" [ "AddedToProjectV2Event" ])
        added_to_project_v2_event;
      Option.map
        (Field.case "AddedToStackEvent" [ "AddedToStackEvent" ])
        added_to_stack_event;
      Option.map (Field.case "App" [ "App" ]) app;
      Option.map (Field.case "AssignedEvent" [ "AssignedEvent" ]) assigned_event;
      Option.map
        (Field.case "AutoMergeDisabledEvent" [ "AutoMergeDisabledEvent" ])
        auto_merge_disabled_event;
      Option.map
        (Field.case "AutoMergeEnabledEvent" [ "AutoMergeEnabledEvent" ])
        auto_merge_enabled_event;
      Option.map
        (Field.case "AutoRebaseEnabledEvent" [ "AutoRebaseEnabledEvent" ])
        auto_rebase_enabled_event;
      Option.map
        (Field.case "AutoSquashEnabledEvent" [ "AutoSquashEnabledEvent" ])
        auto_squash_enabled_event;
      Option.map
        (Field.case "AutomaticBaseChangeFailedEvent"
           [ "AutomaticBaseChangeFailedEvent" ])
        automatic_base_change_failed_event;
      Option.map
        (Field.case "AutomaticBaseChangeSucceededEvent"
           [ "AutomaticBaseChangeSucceededEvent" ])
        automatic_base_change_succeeded_event;
      Option.map
        (Field.case "BaseRefChangedEvent" [ "BaseRefChangedEvent" ])
        base_ref_changed_event;
      Option.map
        (Field.case "BaseRefDeletedEvent" [ "BaseRefDeletedEvent" ])
        base_ref_deleted_event;
      Option.map
        (Field.case "BaseRefForcePushedEvent" [ "BaseRefForcePushedEvent" ])
        base_ref_force_pushed_event;
      Option.map (Field.case "Blob" [ "Blob" ]) blob;
      Option.map
        (Field.case "BlockedByAddedEvent" [ "BlockedByAddedEvent" ])
        blocked_by_added_event;
      Option.map
        (Field.case "BlockedByRemovedEvent" [ "BlockedByRemovedEvent" ])
        blocked_by_removed_event;
      Option.map
        (Field.case "BlockingAddedEvent" [ "BlockingAddedEvent" ])
        blocking_added_event;
      Option.map
        (Field.case "BlockingRemovedEvent" [ "BlockingRemovedEvent" ])
        blocking_removed_event;
      Option.map (Field.case "Bot" [ "Bot" ]) bot;
      Option.map
        (Field.case "BranchProtectionRule" [ "BranchProtectionRule" ])
        branch_protection_rule;
      Option.map
        (Field.case "BypassForcePushAllowance" [ "BypassForcePushAllowance" ])
        bypass_force_push_allowance;
      Option.map
        (Field.case "BypassPullRequestAllowance"
           [ "BypassPullRequestAllowance" ])
        bypass_pull_request_allowance;
      Option.map (Field.case "CWE" [ "CWE" ]) cwe;
      Option.map (Field.case "CheckRun" [ "CheckRun" ]) check_run;
      Option.map (Field.case "CheckSuite" [ "CheckSuite" ]) check_suite;
      Option.map (Field.case "ClosedEvent" [ "ClosedEvent" ]) closed_event;
      Option.map
        (Field.case "CodeOfConduct" [ "CodeOfConduct" ])
        code_of_conduct;
      Option.map
        (Field.case "CommentDeletedEvent" [ "CommentDeletedEvent" ])
        comment_deleted_event;
      Option.map (Field.case "Commit" [ "Commit" ]) commit;
      Option.map (Field.case "CommitComment" [ "CommitComment" ]) commit_comment;
      Option.map
        (Field.case "CommitCommentThread" [ "CommitCommentThread" ])
        commit_comment_thread;
      Option.map (Field.case "Comparison" [ "Comparison" ]) comparison;
      Option.map
        (Field.case "ConnectedEvent" [ "ConnectedEvent" ])
        connected_event;
      Option.map
        (Field.case "ConvertToDraftEvent" [ "ConvertToDraftEvent" ])
        convert_to_draft_event;
      Option.map
        (Field.case "ConvertedFromDraftEvent" [ "ConvertedFromDraftEvent" ])
        converted_from_draft_event;
      Option.map
        (Field.case "ConvertedNoteToIssueEvent" [ "ConvertedNoteToIssueEvent" ])
        converted_note_to_issue_event;
      Option.map
        (Field.case "ConvertedToDiscussionEvent"
           [ "ConvertedToDiscussionEvent" ])
        converted_to_discussion_event;
      Option.map
        (Field.case "CrossReferencedEvent" [ "CrossReferencedEvent" ])
        cross_referenced_event;
      Option.map
        (Field.case "DemilestonedEvent" [ "DemilestonedEvent" ])
        demilestoned_event;
      Option.map
        (Field.case "DependencyGraphManifest" [ "DependencyGraphManifest" ])
        dependency_graph_manifest;
      Option.map (Field.case "DeployKey" [ "DeployKey" ]) deploy_key;
      Option.map (Field.case "DeployedEvent" [ "DeployedEvent" ]) deployed_event;
      Option.map (Field.case "Deployment" [ "Deployment" ]) deployment;
      Option.map
        (Field.case "DeploymentEnvironmentChangedEvent"
           [ "DeploymentEnvironmentChangedEvent" ])
        deployment_environment_changed_event;
      Option.map
        (Field.case "DeploymentReview" [ "DeploymentReview" ])
        deployment_review;
      Option.map
        (Field.case "DeploymentStatus" [ "DeploymentStatus" ])
        deployment_status;
      Option.map
        (Field.case "DisconnectedEvent" [ "DisconnectedEvent" ])
        disconnected_event;
      Option.map (Field.case "Discussion" [ "Discussion" ]) discussion;
      Option.map
        (Field.case "DiscussionCategory" [ "DiscussionCategory" ])
        discussion_category;
      Option.map
        (Field.case "DiscussionComment" [ "DiscussionComment" ])
        discussion_comment;
      Option.map
        (Field.case "DiscussionPoll" [ "DiscussionPoll" ])
        discussion_poll;
      Option.map
        (Field.case "DiscussionPollOption" [ "DiscussionPollOption" ])
        discussion_poll_option;
      Option.map (Field.case "DraftIssue" [ "DraftIssue" ]) draft_issue;
      Option.map (Field.case "Enterprise" [ "Enterprise" ]) enterprise;
      Option.map
        (Field.case "EnterpriseAdministratorInvitation"
           [ "EnterpriseAdministratorInvitation" ])
        enterprise_administrator_invitation;
      Option.map
        (Field.case "EnterpriseIdentityProvider"
           [ "EnterpriseIdentityProvider" ])
        enterprise_identity_provider;
      Option.map
        (Field.case "EnterpriseMemberInvitation"
           [ "EnterpriseMemberInvitation" ])
        enterprise_member_invitation;
      Option.map
        (Field.case "EnterpriseRepositoryInfo" [ "EnterpriseRepositoryInfo" ])
        enterprise_repository_info;
      Option.map
        (Field.case "EnterpriseServerInstallation"
           [ "EnterpriseServerInstallation" ])
        enterprise_server_installation;
      Option.map
        (Field.case "EnterpriseServerUserAccount"
           [ "EnterpriseServerUserAccount" ])
        enterprise_server_user_account;
      Option.map
        (Field.case "EnterpriseServerUserAccountEmail"
           [ "EnterpriseServerUserAccountEmail" ])
        enterprise_server_user_account_email;
      Option.map
        (Field.case "EnterpriseServerUserAccountsUpload"
           [ "EnterpriseServerUserAccountsUpload" ])
        enterprise_server_user_accounts_upload;
      Option.map
        (Field.case "EnterpriseTeam" [ "EnterpriseTeam" ])
        enterprise_team;
      Option.map
        (Field.case "EnterpriseUserAccount" [ "EnterpriseUserAccount" ])
        enterprise_user_account;
      Option.map (Field.case "Environment" [ "Environment" ]) environment;
      Option.map
        (Field.case "ExternalIdentity" [ "ExternalIdentity" ])
        external_identity;
      Option.map (Field.case "Gist" [ "Gist" ]) gist;
      Option.map (Field.case "GistComment" [ "GistComment" ]) gist_comment;
      Option.map
        (Field.case "HeadRefDeletedEvent" [ "HeadRefDeletedEvent" ])
        head_ref_deleted_event;
      Option.map
        (Field.case "HeadRefForcePushedEvent" [ "HeadRefForcePushedEvent" ])
        head_ref_force_pushed_event;
      Option.map
        (Field.case "HeadRefRestoredEvent" [ "HeadRefRestoredEvent" ])
        head_ref_restored_event;
      Option.map
        (Field.case "IpAllowListEntry" [ "IpAllowListEntry" ])
        ip_allow_list_entry;
      Option.map (Field.case "Issue" [ "Issue" ]) issue;
      Option.map (Field.case "IssueComment" [ "IssueComment" ]) issue_comment;
      Option.map
        (Field.case "IssueCommentPinnedEvent" [ "IssueCommentPinnedEvent" ])
        issue_comment_pinned_event;
      Option.map
        (Field.case "IssueCommentUnpinnedEvent" [ "IssueCommentUnpinnedEvent" ])
        issue_comment_unpinned_event;
      Option.map
        (Field.case "IssueFieldAddedEvent" [ "IssueFieldAddedEvent" ])
        issue_field_added_event;
      Option.map
        (Field.case "IssueFieldChangedEvent" [ "IssueFieldChangedEvent" ])
        issue_field_changed_event;
      Option.map
        (Field.case "IssueFieldDate" [ "IssueFieldDate" ])
        issue_field_date;
      Option.map
        (Field.case "IssueFieldDateValue" [ "IssueFieldDateValue" ])
        issue_field_date_value;
      Option.map
        (Field.case "IssueFieldMultiSelect" [ "IssueFieldMultiSelect" ])
        issue_field_multi_select;
      Option.map
        (Field.case "IssueFieldMultiSelectValue"
           [ "IssueFieldMultiSelectValue" ])
        issue_field_multi_select_value;
      Option.map
        (Field.case "IssueFieldNumber" [ "IssueFieldNumber" ])
        issue_field_number;
      Option.map
        (Field.case "IssueFieldNumberValue" [ "IssueFieldNumberValue" ])
        issue_field_number_value;
      Option.map
        (Field.case "IssueFieldRemovedEvent" [ "IssueFieldRemovedEvent" ])
        issue_field_removed_event;
      Option.map
        (Field.case "IssueFieldSingleSelect" [ "IssueFieldSingleSelect" ])
        issue_field_single_select;
      Option.map
        (Field.case "IssueFieldSingleSelectOption"
           [ "IssueFieldSingleSelectOption" ])
        issue_field_single_select_option;
      Option.map
        (Field.case "IssueFieldSingleSelectValue"
           [ "IssueFieldSingleSelectValue" ])
        issue_field_single_select_value;
      Option.map
        (Field.case "IssueFieldText" [ "IssueFieldText" ])
        issue_field_text;
      Option.map
        (Field.case "IssueFieldTextValue" [ "IssueFieldTextValue" ])
        issue_field_text_value;
      Option.map (Field.case "IssueType" [ "IssueType" ]) issue_type;
      Option.map
        (Field.case "IssueTypeAddedEvent" [ "IssueTypeAddedEvent" ])
        issue_type_added_event;
      Option.map
        (Field.case "IssueTypeChangedEvent" [ "IssueTypeChangedEvent" ])
        issue_type_changed_event;
      Option.map
        (Field.case "IssueTypeRemovedEvent" [ "IssueTypeRemovedEvent" ])
        issue_type_removed_event;
      Option.map (Field.case "Label" [ "Label" ]) label;
      Option.map (Field.case "LabeledEvent" [ "LabeledEvent" ]) labeled_event;
      Option.map (Field.case "Language" [ "Language" ]) language;
      Option.map (Field.case "License" [ "License" ]) license;
      Option.map (Field.case "LinkedBranch" [ "LinkedBranch" ]) linked_branch;
      Option.map (Field.case "LockedEvent" [ "LockedEvent" ]) locked_event;
      Option.map (Field.case "Mannequin" [ "Mannequin" ]) mannequin;
      Option.map
        (Field.case "MarkedAsDuplicateEvent" [ "MarkedAsDuplicateEvent" ])
        marked_as_duplicate_event;
      Option.map
        (Field.case "MarketplaceCategory" [ "MarketplaceCategory" ])
        marketplace_category;
      Option.map
        (Field.case "MarketplaceListing" [ "MarketplaceListing" ])
        marketplace_listing;
      Option.map
        (Field.case "MemberFeatureRequestNotification"
           [ "MemberFeatureRequestNotification" ])
        member_feature_request_notification;
      Option.map
        (Field.case "MembersCanDeleteReposClearAuditEntry"
           [ "MembersCanDeleteReposClearAuditEntry" ])
        members_can_delete_repos_clear_audit_entry;
      Option.map
        (Field.case "MembersCanDeleteReposDisableAuditEntry"
           [ "MembersCanDeleteReposDisableAuditEntry" ])
        members_can_delete_repos_disable_audit_entry;
      Option.map
        (Field.case "MembersCanDeleteReposEnableAuditEntry"
           [ "MembersCanDeleteReposEnableAuditEntry" ])
        members_can_delete_repos_enable_audit_entry;
      Option.map
        (Field.case "MentionedEvent" [ "MentionedEvent" ])
        mentioned_event;
      Option.map (Field.case "MergeQueue" [ "MergeQueue" ]) merge_queue;
      Option.map
        (Field.case "MergeQueueEntry" [ "MergeQueueEntry" ])
        merge_queue_entry;
      Option.map (Field.case "MergedEvent" [ "MergedEvent" ]) merged_event;
      Option.map
        (Field.case "MigrationSource" [ "MigrationSource" ])
        migration_source;
      Option.map (Field.case "Milestone" [ "Milestone" ]) milestone;
      Option.map
        (Field.case "MilestonedEvent" [ "MilestonedEvent" ])
        milestoned_event;
      Option.map
        (Field.case "MovedColumnsInProjectEvent"
           [ "MovedColumnsInProjectEvent" ])
        moved_columns_in_project_event;
      Option.map (Field.case "OIDCProvider" [ "OIDCProvider" ]) oidc_provider;
      Option.map
        (Field.case "OauthApplicationCreateAuditEntry"
           [ "OauthApplicationCreateAuditEntry" ])
        oauth_application_create_audit_entry;
      Option.map
        (Field.case "OrgAddBillingManagerAuditEntry"
           [ "OrgAddBillingManagerAuditEntry" ])
        org_add_billing_manager_audit_entry;
      Option.map
        (Field.case "OrgAddMemberAuditEntry" [ "OrgAddMemberAuditEntry" ])
        org_add_member_audit_entry;
      Option.map
        (Field.case "OrgBlockUserAuditEntry" [ "OrgBlockUserAuditEntry" ])
        org_block_user_audit_entry;
      Option.map
        (Field.case "OrgConfigDisableCollaboratorsOnlyAuditEntry"
           [ "OrgConfigDisableCollaboratorsOnlyAuditEntry" ])
        org_config_disable_collaborators_only_audit_entry;
      Option.map
        (Field.case "OrgConfigEnableCollaboratorsOnlyAuditEntry"
           [ "OrgConfigEnableCollaboratorsOnlyAuditEntry" ])
        org_config_enable_collaborators_only_audit_entry;
      Option.map
        (Field.case "OrgCreateAuditEntry" [ "OrgCreateAuditEntry" ])
        org_create_audit_entry;
      Option.map
        (Field.case "OrgDisableOauthAppRestrictionsAuditEntry"
           [ "OrgDisableOauthAppRestrictionsAuditEntry" ])
        org_disable_oauth_app_restrictions_audit_entry;
      Option.map
        (Field.case "OrgDisableSamlAuditEntry" [ "OrgDisableSamlAuditEntry" ])
        org_disable_saml_audit_entry;
      Option.map
        (Field.case "OrgDisableTwoFactorRequirementAuditEntry"
           [ "OrgDisableTwoFactorRequirementAuditEntry" ])
        org_disable_two_factor_requirement_audit_entry;
      Option.map
        (Field.case "OrgEnableOauthAppRestrictionsAuditEntry"
           [ "OrgEnableOauthAppRestrictionsAuditEntry" ])
        org_enable_oauth_app_restrictions_audit_entry;
      Option.map
        (Field.case "OrgEnableSamlAuditEntry" [ "OrgEnableSamlAuditEntry" ])
        org_enable_saml_audit_entry;
      Option.map
        (Field.case "OrgEnableTwoFactorRequirementAuditEntry"
           [ "OrgEnableTwoFactorRequirementAuditEntry" ])
        org_enable_two_factor_requirement_audit_entry;
      Option.map
        (Field.case "OrgInviteMemberAuditEntry" [ "OrgInviteMemberAuditEntry" ])
        org_invite_member_audit_entry;
      Option.map
        (Field.case "OrgInviteToBusinessAuditEntry"
           [ "OrgInviteToBusinessAuditEntry" ])
        org_invite_to_business_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessApprovedAuditEntry"
           [ "OrgOauthAppAccessApprovedAuditEntry" ])
        org_oauth_app_access_approved_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessBlockedAuditEntry"
           [ "OrgOauthAppAccessBlockedAuditEntry" ])
        org_oauth_app_access_blocked_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessDeniedAuditEntry"
           [ "OrgOauthAppAccessDeniedAuditEntry" ])
        org_oauth_app_access_denied_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessRequestedAuditEntry"
           [ "OrgOauthAppAccessRequestedAuditEntry" ])
        org_oauth_app_access_requested_audit_entry;
      Option.map
        (Field.case "OrgOauthAppAccessUnblockedAuditEntry"
           [ "OrgOauthAppAccessUnblockedAuditEntry" ])
        org_oauth_app_access_unblocked_audit_entry;
      Option.map
        (Field.case "OrgRemoveBillingManagerAuditEntry"
           [ "OrgRemoveBillingManagerAuditEntry" ])
        org_remove_billing_manager_audit_entry;
      Option.map
        (Field.case "OrgRemoveMemberAuditEntry" [ "OrgRemoveMemberAuditEntry" ])
        org_remove_member_audit_entry;
      Option.map
        (Field.case "OrgRemoveOutsideCollaboratorAuditEntry"
           [ "OrgRemoveOutsideCollaboratorAuditEntry" ])
        org_remove_outside_collaborator_audit_entry;
      Option.map
        (Field.case "OrgRestoreMemberAuditEntry"
           [ "OrgRestoreMemberAuditEntry" ])
        org_restore_member_audit_entry;
      Option.map
        (Field.case "OrgUnblockUserAuditEntry" [ "OrgUnblockUserAuditEntry" ])
        org_unblock_user_audit_entry;
      Option.map
        (Field.case "OrgUpdateDefaultRepositoryPermissionAuditEntry"
           [ "OrgUpdateDefaultRepositoryPermissionAuditEntry" ])
        org_update_default_repository_permission_audit_entry;
      Option.map
        (Field.case "OrgUpdateMemberAuditEntry" [ "OrgUpdateMemberAuditEntry" ])
        org_update_member_audit_entry;
      Option.map
        (Field.case "OrgUpdateMemberRepositoryCreationPermissionAuditEntry"
           [ "OrgUpdateMemberRepositoryCreationPermissionAuditEntry" ])
        org_update_member_repository_creation_permission_audit_entry;
      Option.map
        (Field.case "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry"
           [ "OrgUpdateMemberRepositoryInvitationPermissionAuditEntry" ])
        org_update_member_repository_invitation_permission_audit_entry;
      Option.map (Field.case "Organization" [ "Organization" ]) organization;
      Option.map
        (Field.case "OrganizationIdentityProvider"
           [ "OrganizationIdentityProvider" ])
        organization_identity_provider;
      Option.map
        (Field.case "OrganizationInvitation" [ "OrganizationInvitation" ])
        organization_invitation;
      Option.map (Field.case "Package" [ "Package" ]) package;
      Option.map (Field.case "PackageFile" [ "PackageFile" ]) package_file;
      Option.map (Field.case "PackageTag" [ "PackageTag" ]) package_tag;
      Option.map
        (Field.case "PackageVersion" [ "PackageVersion" ])
        package_version;
      Option.map
        (Field.case "ParentIssueAddedEvent" [ "ParentIssueAddedEvent" ])
        parent_issue_added_event;
      Option.map
        (Field.case "ParentIssueRemovedEvent" [ "ParentIssueRemovedEvent" ])
        parent_issue_removed_event;
      Option.map
        (Field.case "PendingAssigneeSuggestion" [ "PendingAssigneeSuggestion" ])
        pending_assignee_suggestion;
      Option.map
        (Field.case "PendingCloseSuggestion" [ "PendingCloseSuggestion" ])
        pending_close_suggestion;
      Option.map
        (Field.case "PendingFieldSuggestion" [ "PendingFieldSuggestion" ])
        pending_field_suggestion;
      Option.map
        (Field.case "PendingLabelSuggestion" [ "PendingLabelSuggestion" ])
        pending_label_suggestion;
      Option.map
        (Field.case "PendingTypeSuggestion" [ "PendingTypeSuggestion" ])
        pending_type_suggestion;
      Option.map
        (Field.case "PinnedDiscussion" [ "PinnedDiscussion" ])
        pinned_discussion;
      Option.map
        (Field.case "PinnedEnvironment" [ "PinnedEnvironment" ])
        pinned_environment;
      Option.map (Field.case "PinnedEvent" [ "PinnedEvent" ]) pinned_event;
      Option.map (Field.case "PinnedIssue" [ "PinnedIssue" ]) pinned_issue;
      Option.map
        (Field.case "PinnedIssueComment" [ "PinnedIssueComment" ])
        pinned_issue_comment;
      Option.map
        (Field.case "PlanningStatus" [ "PlanningStatus" ])
        planning_status;
      Option.map
        (Field.case "PrivateRepositoryForkingDisableAuditEntry"
           [ "PrivateRepositoryForkingDisableAuditEntry" ])
        private_repository_forking_disable_audit_entry;
      Option.map
        (Field.case "PrivateRepositoryForkingEnableAuditEntry"
           [ "PrivateRepositoryForkingEnableAuditEntry" ])
        private_repository_forking_enable_audit_entry;
      Option.map (Field.case "Project" [ "Project" ]) project;
      Option.map (Field.case "ProjectCard" [ "ProjectCard" ]) project_card;
      Option.map (Field.case "ProjectColumn" [ "ProjectColumn" ]) project_column;
      Option.map (Field.case "ProjectV2" [ "ProjectV2" ]) project_v2;
      Option.map
        (Field.case "ProjectV2Field" [ "ProjectV2Field" ])
        project_v2_field;
      Option.map
        (Field.case "ProjectV2Item" [ "ProjectV2Item" ])
        project_v2_item;
      Option.map
        (Field.case "ProjectV2ItemFieldDateValue"
           [ "ProjectV2ItemFieldDateValue" ])
        project_v2_item_field_date_value;
      Option.map
        (Field.case "ProjectV2ItemFieldIterationValue"
           [ "ProjectV2ItemFieldIterationValue" ])
        project_v2_item_field_iteration_value;
      Option.map
        (Field.case "ProjectV2ItemFieldMultiSelectValue"
           [ "ProjectV2ItemFieldMultiSelectValue" ])
        project_v2_item_field_multi_select_value;
      Option.map
        (Field.case "ProjectV2ItemFieldNumberValue"
           [ "ProjectV2ItemFieldNumberValue" ])
        project_v2_item_field_number_value;
      Option.map
        (Field.case "ProjectV2ItemFieldSingleSelectValue"
           [ "ProjectV2ItemFieldSingleSelectValue" ])
        project_v2_item_field_single_select_value;
      Option.map
        (Field.case "ProjectV2ItemFieldTextValue"
           [ "ProjectV2ItemFieldTextValue" ])
        project_v2_item_field_text_value;
      Option.map
        (Field.case "ProjectV2ItemStatusChangedEvent"
           [ "ProjectV2ItemStatusChangedEvent" ])
        project_v2_item_status_changed_event;
      Option.map
        (Field.case "ProjectV2IterationField" [ "ProjectV2IterationField" ])
        project_v2_iteration_field;
      Option.map
        (Field.case "ProjectV2MultiSelectField" [ "ProjectV2MultiSelectField" ])
        project_v2_multi_select_field;
      Option.map
        (Field.case "ProjectV2SingleSelectField"
           [ "ProjectV2SingleSelectField" ])
        project_v2_single_select_field;
      Option.map
        (Field.case "ProjectV2StatusUpdate" [ "ProjectV2StatusUpdate" ])
        project_v2_status_update;
      Option.map
        (Field.case "ProjectV2View" [ "ProjectV2View" ])
        project_v2_view;
      Option.map
        (Field.case "ProjectV2Workflow" [ "ProjectV2Workflow" ])
        project_v2_workflow;
      Option.map (Field.case "PublicKey" [ "PublicKey" ]) public_key;
      Option.map (Field.case "PullRequest" [ "PullRequest" ]) pull_request;
      Option.map
        (Field.case "PullRequestCommit" [ "PullRequestCommit" ])
        pull_request_commit;
      Option.map
        (Field.case "PullRequestCommitCommentThread"
           [ "PullRequestCommitCommentThread" ])
        pull_request_commit_comment_thread;
      Option.map
        (Field.case "PullRequestReview" [ "PullRequestReview" ])
        pull_request_review;
      Option.map
        (Field.case "PullRequestReviewComment" [ "PullRequestReviewComment" ])
        pull_request_review_comment;
      Option.map
        (Field.case "PullRequestReviewThread" [ "PullRequestReviewThread" ])
        pull_request_review_thread;
      Option.map
        (Field.case "PullRequestStack" [ "PullRequestStack" ])
        pull_request_stack;
      Option.map
        (Field.case "PullRequestStackEntry" [ "PullRequestStackEntry" ])
        pull_request_stack_entry;
      Option.map
        (Field.case "PullRequestThread" [ "PullRequestThread" ])
        pull_request_thread;
      Option.map (Field.case "Push" [ "Push" ]) push;
      Option.map (Field.case "PushAllowance" [ "PushAllowance" ]) push_allowance;
      Option.map (Field.case "Query" [ "Query" ]) query;
      Option.map (Field.case "Reaction" [ "Reaction" ]) reaction;
      Option.map
        (Field.case "ReadyForReviewEvent" [ "ReadyForReviewEvent" ])
        ready_for_review_event;
      Option.map (Field.case "Ref" [ "Ref" ]) ref;
      Option.map
        (Field.case "ReferencedEvent" [ "ReferencedEvent" ])
        referenced_event;
      Option.map (Field.case "Release" [ "Release" ]) release;
      Option.map (Field.case "ReleaseAsset" [ "ReleaseAsset" ]) release_asset;
      Option.map
        (Field.case "RemovedFromMergeQueueEvent"
           [ "RemovedFromMergeQueueEvent" ])
        removed_from_merge_queue_event;
      Option.map
        (Field.case "RemovedFromProjectEvent" [ "RemovedFromProjectEvent" ])
        removed_from_project_event;
      Option.map
        (Field.case "RemovedFromProjectV2Event" [ "RemovedFromProjectV2Event" ])
        removed_from_project_v2_event;
      Option.map
        (Field.case "RemovedFromStackEvent" [ "RemovedFromStackEvent" ])
        removed_from_stack_event;
      Option.map
        (Field.case "RenamedTitleEvent" [ "RenamedTitleEvent" ])
        renamed_title_event;
      Option.map (Field.case "ReopenedEvent" [ "ReopenedEvent" ]) reopened_event;
      Option.map
        (Field.case "RepoAccessAuditEntry" [ "RepoAccessAuditEntry" ])
        repo_access_audit_entry;
      Option.map
        (Field.case "RepoAddMemberAuditEntry" [ "RepoAddMemberAuditEntry" ])
        repo_add_member_audit_entry;
      Option.map
        (Field.case "RepoAddTopicAuditEntry" [ "RepoAddTopicAuditEntry" ])
        repo_add_topic_audit_entry;
      Option.map
        (Field.case "RepoArchivedAuditEntry" [ "RepoArchivedAuditEntry" ])
        repo_archived_audit_entry;
      Option.map
        (Field.case "RepoChangeMergeSettingAuditEntry"
           [ "RepoChangeMergeSettingAuditEntry" ])
        repo_change_merge_setting_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableAnonymousGitAccessAuditEntry"
           [ "RepoConfigDisableAnonymousGitAccessAuditEntry" ])
        repo_config_disable_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableCollaboratorsOnlyAuditEntry"
           [ "RepoConfigDisableCollaboratorsOnlyAuditEntry" ])
        repo_config_disable_collaborators_only_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableContributorsOnlyAuditEntry"
           [ "RepoConfigDisableContributorsOnlyAuditEntry" ])
        repo_config_disable_contributors_only_audit_entry;
      Option.map
        (Field.case "RepoConfigDisableSockpuppetDisallowedAuditEntry"
           [ "RepoConfigDisableSockpuppetDisallowedAuditEntry" ])
        repo_config_disable_sockpuppet_disallowed_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableAnonymousGitAccessAuditEntry"
           [ "RepoConfigEnableAnonymousGitAccessAuditEntry" ])
        repo_config_enable_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableCollaboratorsOnlyAuditEntry"
           [ "RepoConfigEnableCollaboratorsOnlyAuditEntry" ])
        repo_config_enable_collaborators_only_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableContributorsOnlyAuditEntry"
           [ "RepoConfigEnableContributorsOnlyAuditEntry" ])
        repo_config_enable_contributors_only_audit_entry;
      Option.map
        (Field.case "RepoConfigEnableSockpuppetDisallowedAuditEntry"
           [ "RepoConfigEnableSockpuppetDisallowedAuditEntry" ])
        repo_config_enable_sockpuppet_disallowed_audit_entry;
      Option.map
        (Field.case "RepoConfigLockAnonymousGitAccessAuditEntry"
           [ "RepoConfigLockAnonymousGitAccessAuditEntry" ])
        repo_config_lock_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoConfigUnlockAnonymousGitAccessAuditEntry"
           [ "RepoConfigUnlockAnonymousGitAccessAuditEntry" ])
        repo_config_unlock_anonymous_git_access_audit_entry;
      Option.map
        (Field.case "RepoCreateAuditEntry" [ "RepoCreateAuditEntry" ])
        repo_create_audit_entry;
      Option.map
        (Field.case "RepoDestroyAuditEntry" [ "RepoDestroyAuditEntry" ])
        repo_destroy_audit_entry;
      Option.map
        (Field.case "RepoRemoveMemberAuditEntry"
           [ "RepoRemoveMemberAuditEntry" ])
        repo_remove_member_audit_entry;
      Option.map
        (Field.case "RepoRemoveTopicAuditEntry" [ "RepoRemoveTopicAuditEntry" ])
        repo_remove_topic_audit_entry;
      Option.map (Field.case "Repository" [ "Repository" ]) repository;
      Option.map
        (Field.case "RepositoryCustomProperty" [ "RepositoryCustomProperty" ])
        repository_custom_property;
      Option.map
        (Field.case "RepositoryInvitation" [ "RepositoryInvitation" ])
        repository_invitation;
      Option.map
        (Field.case "RepositoryMigration" [ "RepositoryMigration" ])
        repository_migration;
      Option.map
        (Field.case "RepositoryRule" [ "RepositoryRule" ])
        repository_rule;
      Option.map
        (Field.case "RepositoryRuleset" [ "RepositoryRuleset" ])
        repository_ruleset;
      Option.map
        (Field.case "RepositoryRulesetBypassActor"
           [ "RepositoryRulesetBypassActor" ])
        repository_ruleset_bypass_actor;
      Option.map
        (Field.case "RepositoryTopic" [ "RepositoryTopic" ])
        repository_topic;
      Option.map
        (Field.case "RepositoryVisibilityChangeDisableAuditEntry"
           [ "RepositoryVisibilityChangeDisableAuditEntry" ])
        repository_visibility_change_disable_audit_entry;
      Option.map
        (Field.case "RepositoryVisibilityChangeEnableAuditEntry"
           [ "RepositoryVisibilityChangeEnableAuditEntry" ])
        repository_visibility_change_enable_audit_entry;
      Option.map
        (Field.case "RepositoryVulnerabilityAlert"
           [ "RepositoryVulnerabilityAlert" ])
        repository_vulnerability_alert;
      Option.map
        (Field.case "ReviewDismissalAllowance" [ "ReviewDismissalAllowance" ])
        review_dismissal_allowance;
      Option.map
        (Field.case "ReviewDismissedEvent" [ "ReviewDismissedEvent" ])
        review_dismissed_event;
      Option.map (Field.case "ReviewRequest" [ "ReviewRequest" ]) review_request;
      Option.map
        (Field.case "ReviewRequestRemovedEvent" [ "ReviewRequestRemovedEvent" ])
        review_request_removed_event;
      Option.map
        (Field.case "ReviewRequestedEvent" [ "ReviewRequestedEvent" ])
        review_requested_event;
      Option.map (Field.case "SavedReply" [ "SavedReply" ]) saved_reply;
      Option.map
        (Field.case "SecurityAdvisory" [ "SecurityAdvisory" ])
        security_advisory;
      Option.map
        (Field.case "SponsorsActivity" [ "SponsorsActivity" ])
        sponsors_activity;
      Option.map
        (Field.case "SponsorsListing" [ "SponsorsListing" ])
        sponsors_listing;
      Option.map
        (Field.case "SponsorsListingFeaturedItem"
           [ "SponsorsListingFeaturedItem" ])
        sponsors_listing_featured_item;
      Option.map (Field.case "SponsorsTier" [ "SponsorsTier" ]) sponsors_tier;
      Option.map (Field.case "Sponsorship" [ "Sponsorship" ]) sponsorship;
      Option.map
        (Field.case "SponsorshipNewsletter" [ "SponsorshipNewsletter" ])
        sponsorship_newsletter;
      Option.map (Field.case "Status" [ "Status" ]) status;
      Option.map
        (Field.case "StatusCheckRollup" [ "StatusCheckRollup" ])
        status_check_rollup;
      Option.map (Field.case "StatusContext" [ "StatusContext" ]) status_context;
      Option.map
        (Field.case "SubIssueAddedEvent" [ "SubIssueAddedEvent" ])
        sub_issue_added_event;
      Option.map
        (Field.case "SubIssueRemovedEvent" [ "SubIssueRemovedEvent" ])
        sub_issue_removed_event;
      Option.map
        (Field.case "SubscribedEvent" [ "SubscribedEvent" ])
        subscribed_event;
      Option.map (Field.case "Team" [ "Team" ]) team;
      Option.map
        (Field.case "TeamAddMemberAuditEntry" [ "TeamAddMemberAuditEntry" ])
        team_add_member_audit_entry;
      Option.map
        (Field.case "TeamAddRepositoryAuditEntry"
           [ "TeamAddRepositoryAuditEntry" ])
        team_add_repository_audit_entry;
      Option.map
        (Field.case "TeamChangeParentTeamAuditEntry"
           [ "TeamChangeParentTeamAuditEntry" ])
        team_change_parent_team_audit_entry;
      Option.map
        (Field.case "TeamRemoveMemberAuditEntry"
           [ "TeamRemoveMemberAuditEntry" ])
        team_remove_member_audit_entry;
      Option.map
        (Field.case "TeamRemoveRepositoryAuditEntry"
           [ "TeamRemoveRepositoryAuditEntry" ])
        team_remove_repository_audit_entry;
      Option.map (Field.case "Topic" [ "Topic" ]) topic;
      Option.map
        (Field.case "TransferredEvent" [ "TransferredEvent" ])
        transferred_event;
      Option.map (Field.case "Tree" [ "Tree" ]) tree;
      Option.map
        (Field.case "UnassignedEvent" [ "UnassignedEvent" ])
        unassigned_event;
      Option.map
        (Field.case "UnlabeledEvent" [ "UnlabeledEvent" ])
        unlabeled_event;
      Option.map (Field.case "UnlockedEvent" [ "UnlockedEvent" ]) unlocked_event;
      Option.map
        (Field.case "UnmarkedAsDuplicateEvent" [ "UnmarkedAsDuplicateEvent" ])
        unmarked_as_duplicate_event;
      Option.map (Field.case "UnpinnedEvent" [ "UnpinnedEvent" ]) unpinned_event;
      Option.map
        (Field.case "UnsubscribedEvent" [ "UnsubscribedEvent" ])
        unsubscribed_event;
      Option.map (Field.case "User" [ "User" ]) user;
      Option.map
        (Field.case "UserBlockedEvent" [ "UserBlockedEvent" ])
        user_blocked_event;
      Option.map
        (Field.case "UserContentEdit" [ "UserContentEdit" ])
        user_content_edit;
      Option.map (Field.case "UserList" [ "UserList" ]) user_list;
      Option.map
        (Field.case "UserNamespaceRepository" [ "UserNamespaceRepository" ])
        user_namespace_repository;
      Option.map (Field.case "UserStatus" [ "UserStatus" ]) user_status;
      Option.map
        (Field.case "VerifiableDomain" [ "VerifiableDomain" ])
        verifiable_domain;
      Option.map (Field.case "Workflow" [ "Workflow" ]) workflow;
      Option.map (Field.case "WorkflowRun" [ "WorkflowRun" ]) workflow_run;
      Option.map
        (Field.case "WorkflowRunFile" [ "WorkflowRunFile" ])
        workflow_run_file;
    ]
