(** The schema's types, with no values: the phantom types of its objects, interfaces and unions, its connections, enums, custom scalars and input objects. The modules of the types refer to each other through these, without recursive modules. *)

type query = Graphql_select.query
type mutation = Graphql_select.mutation

type any
(** The type of the identifiers that the schema does not tie to a type. *)

(* Objects, interfaces and unions. *)

type abort_queued_migrations_payload
(** @canonical Github_graphql.Abort_queued_migrations_payload.t *)

type abort_repository_migration_payload
(** @canonical Github_graphql.Abort_repository_migration_payload.t *)

type accept_enterprise_administrator_invitation_payload
(** @canonical Github_graphql.Accept_enterprise_administrator_invitation_payload.t *)

type accept_enterprise_member_invitation_payload
(** @canonical Github_graphql.Accept_enterprise_member_invitation_payload.t *)

type accept_topic_suggestion_payload
(** @canonical Github_graphql.Accept_topic_suggestion_payload.t *)

type access_user_namespace_repository_payload
(** @canonical Github_graphql.Access_user_namespace_repository_payload.t *)

type actor
(** @canonical Github_graphql.Actor.t *)

type actor_edge
(** @canonical Github_graphql.Actor_edge.t *)

type actor_location
(** @canonical Github_graphql.Actor_location.t *)

type add_assignees_to_assignable_payload
(** @canonical Github_graphql.Add_assignees_to_assignable_payload.t *)

type add_blocked_by_payload
(** @canonical Github_graphql.Add_blocked_by_payload.t *)

type add_close_issue_references_payload
(** @canonical Github_graphql.Add_close_issue_references_payload.t *)

type add_comment_payload
(** @canonical Github_graphql.Add_comment_payload.t *)

type add_discussion_comment_payload
(** @canonical Github_graphql.Add_discussion_comment_payload.t *)

type add_discussion_poll_vote_payload
(** @canonical Github_graphql.Add_discussion_poll_vote_payload.t *)

type add_enterprise_organization_member_payload
(** @canonical Github_graphql.Add_enterprise_organization_member_payload.t *)

type add_enterprise_support_entitlement_payload
(** @canonical Github_graphql.Add_enterprise_support_entitlement_payload.t *)

type add_labels_to_labelable_payload
(** @canonical Github_graphql.Add_labels_to_labelable_payload.t *)

type add_project_card_payload
(** @canonical Github_graphql.Add_project_card_payload.t *)

type add_project_column_payload
(** @canonical Github_graphql.Add_project_column_payload.t *)

type add_project_v2_draft_issue_payload
(** @canonical Github_graphql.Add_project_v2_draft_issue_payload.t *)

type add_project_v2_item_by_id_payload
(** @canonical Github_graphql.Add_project_v2_item_by_id_payload.t *)

type add_pull_request_creation_cap_bypass_users_payload
(** @canonical Github_graphql.Add_pull_request_creation_cap_bypass_users_payload.t *)

type add_pull_request_review_comment_payload
(** @canonical Github_graphql.Add_pull_request_review_comment_payload.t *)

type add_pull_request_review_payload
(** @canonical Github_graphql.Add_pull_request_review_payload.t *)

type add_pull_request_review_thread_payload
(** @canonical Github_graphql.Add_pull_request_review_thread_payload.t *)

type add_pull_request_review_thread_reply_payload
(** @canonical Github_graphql.Add_pull_request_review_thread_reply_payload.t *)

type add_reaction_payload
(** @canonical Github_graphql.Add_reaction_payload.t *)

type add_relates_to_payload
(** @canonical Github_graphql.Add_relates_to_payload.t *)

type add_star_payload
(** @canonical Github_graphql.Add_star_payload.t *)

type add_sub_issue_payload
(** @canonical Github_graphql.Add_sub_issue_payload.t *)

type add_upvote_payload
(** @canonical Github_graphql.Add_upvote_payload.t *)

type add_verifiable_domain_payload
(** @canonical Github_graphql.Add_verifiable_domain_payload.t *)

type added_to_merge_queue_event
(** @canonical Github_graphql.Added_to_merge_queue_event.t *)

type added_to_project_event
(** @canonical Github_graphql.Added_to_project_event.t *)

type added_to_project_v2_event
(** @canonical Github_graphql.Added_to_project_v2_event.t *)

type added_to_stack_event
(** @canonical Github_graphql.Added_to_stack_event.t *)

type agentic
(** @canonical Github_graphql.Agentic.t *)

type announcement_banner
(** @canonical Github_graphql.Announcement_banner.t *)

type app
(** @canonical Github_graphql.App.t *)

type apply_pending_issue_suggestions_payload
(** @canonical Github_graphql.Apply_pending_issue_suggestions_payload.t *)

type approve_deployments_payload
(** @canonical Github_graphql.Approve_deployments_payload.t *)

type approve_verifiable_domain_payload
(** @canonical Github_graphql.Approve_verifiable_domain_payload.t *)

type archive_project_v2_item_payload
(** @canonical Github_graphql.Archive_project_v2_item_payload.t *)

type archive_pull_request_payload
(** @canonical Github_graphql.Archive_pull_request_payload.t *)

type archive_repository_payload
(** @canonical Github_graphql.Archive_repository_payload.t *)

type assignable
(** @canonical Github_graphql.Assignable.t *)

type assigned_event
(** @canonical Github_graphql.Assigned_event.t *)

type assignee
(** @canonical Github_graphql.Assignee.t *)

type assignee_edge
(** @canonical Github_graphql.Assignee_edge.t *)

type audit_entry
(** @canonical Github_graphql.Audit_entry.t *)

type audit_entry_actor
(** @canonical Github_graphql.Audit_entry_actor.t *)

type auto_merge_disabled_event
(** @canonical Github_graphql.Auto_merge_disabled_event.t *)

type auto_merge_enabled_event
(** @canonical Github_graphql.Auto_merge_enabled_event.t *)

type auto_merge_request
(** @canonical Github_graphql.Auto_merge_request.t *)

type auto_rebase_enabled_event
(** @canonical Github_graphql.Auto_rebase_enabled_event.t *)

type auto_squash_enabled_event
(** @canonical Github_graphql.Auto_squash_enabled_event.t *)

type automatic_base_change_failed_event
(** @canonical Github_graphql.Automatic_base_change_failed_event.t *)

type automatic_base_change_succeeded_event
(** @canonical Github_graphql.Automatic_base_change_succeeded_event.t *)

type base_ref_changed_event
(** @canonical Github_graphql.Base_ref_changed_event.t *)

type base_ref_deleted_event
(** @canonical Github_graphql.Base_ref_deleted_event.t *)

type base_ref_force_pushed_event
(** @canonical Github_graphql.Base_ref_force_pushed_event.t *)

type blame
(** @canonical Github_graphql.Blame.t *)

type blame_range
(** @canonical Github_graphql.Blame_range.t *)

type blob
(** @canonical Github_graphql.Blob.t *)

type blocked_by_added_event
(** @canonical Github_graphql.Blocked_by_added_event.t *)

type blocked_by_removed_event
(** @canonical Github_graphql.Blocked_by_removed_event.t *)

type blocking_added_event
(** @canonical Github_graphql.Blocking_added_event.t *)

type blocking_removed_event
(** @canonical Github_graphql.Blocking_removed_event.t *)

type bot
(** @canonical Github_graphql.Bot.t *)

type branch_actor_allowance_actor
(** @canonical Github_graphql.Branch_actor_allowance_actor.t *)

type branch_name_pattern_parameters
(** @canonical Github_graphql.Branch_name_pattern_parameters.t *)

type branch_protection_rule
(** @canonical Github_graphql.Branch_protection_rule.t *)

type branch_protection_rule_conflict
(** @canonical Github_graphql.Branch_protection_rule_conflict.t *)

type branch_protection_rule_conflict_edge
(** @canonical Github_graphql.Branch_protection_rule_conflict_edge.t *)

type branch_protection_rule_edge
(** @canonical Github_graphql.Branch_protection_rule_edge.t *)

type bypass_actor
(** @canonical Github_graphql.Bypass_actor.t *)

type bypass_force_push_allowance
(** @canonical Github_graphql.Bypass_force_push_allowance.t *)

type bypass_force_push_allowance_edge
(** @canonical Github_graphql.Bypass_force_push_allowance_edge.t *)

type bypass_pull_request_allowance
(** @canonical Github_graphql.Bypass_pull_request_allowance.t *)

type bypass_pull_request_allowance_edge
(** @canonical Github_graphql.Bypass_pull_request_allowance_edge.t *)

type cvss
(** @canonical Github_graphql.Cvss.t *)

type cwe
(** @canonical Github_graphql.Cwe.t *)

type cwe_edge
(** @canonical Github_graphql.Cwe_edge.t *)

type cancel_enterprise_admin_invitation_payload
(** @canonical Github_graphql.Cancel_enterprise_admin_invitation_payload.t *)

type cancel_enterprise_member_invitation_payload
(** @canonical Github_graphql.Cancel_enterprise_member_invitation_payload.t *)

type cancel_sponsorship_payload
(** @canonical Github_graphql.Cancel_sponsorship_payload.t *)

type change_user_status_payload
(** @canonical Github_graphql.Change_user_status_payload.t *)

type check_annotation
(** @canonical Github_graphql.Check_annotation.t *)

type check_annotation_edge
(** @canonical Github_graphql.Check_annotation_edge.t *)

type check_annotation_position
(** @canonical Github_graphql.Check_annotation_position.t *)

type check_annotation_span
(** @canonical Github_graphql.Check_annotation_span.t *)

type check_run
(** @canonical Github_graphql.Check_run.t *)

type check_run_edge
(** @canonical Github_graphql.Check_run_edge.t *)

type check_run_state_count
(** @canonical Github_graphql.Check_run_state_count.t *)

type check_step
(** @canonical Github_graphql.Check_step.t *)

type check_step_edge
(** @canonical Github_graphql.Check_step_edge.t *)

type check_suite
(** @canonical Github_graphql.Check_suite.t *)

type check_suite_edge
(** @canonical Github_graphql.Check_suite_edge.t *)

type claimable
(** @canonical Github_graphql.Claimable.t *)

type clear_labels_from_labelable_payload
(** @canonical Github_graphql.Clear_labels_from_labelable_payload.t *)

type clear_project_v2_item_field_value_payload
(** @canonical Github_graphql.Clear_project_v2_item_field_value_payload.t *)

type clone_project_payload
(** @canonical Github_graphql.Clone_project_payload.t *)

type clone_template_repository_payload
(** @canonical Github_graphql.Clone_template_repository_payload.t *)

type closable
(** @canonical Github_graphql.Closable.t *)

type close_discussion_payload
(** @canonical Github_graphql.Close_discussion_payload.t *)

type close_issue_payload
(** @canonical Github_graphql.Close_issue_payload.t *)

type close_pull_request_payload
(** @canonical Github_graphql.Close_pull_request_payload.t *)

type closed_event
(** @canonical Github_graphql.Closed_event.t *)

type closer
(** @canonical Github_graphql.Closer.t *)

type code_coverage_parameters
(** @canonical Github_graphql.Code_coverage_parameters.t *)

type code_of_conduct
(** @canonical Github_graphql.Code_of_conduct.t *)

type code_quality_parameters
(** @canonical Github_graphql.Code_quality_parameters.t *)

type code_scanning_parameters
(** @canonical Github_graphql.Code_scanning_parameters.t *)

type code_scanning_tool
(** @canonical Github_graphql.Code_scanning_tool.t *)

type comment
(** @canonical Github_graphql.Comment.t *)

type comment_deleted_event
(** @canonical Github_graphql.Comment_deleted_event.t *)

type commit
(** @canonical Github_graphql.Commit.t *)

type commit_author_email_pattern_parameters
(** @canonical Github_graphql.Commit_author_email_pattern_parameters.t *)

type commit_comment
(** @canonical Github_graphql.Commit_comment.t *)

type commit_comment_edge
(** @canonical Github_graphql.Commit_comment_edge.t *)

type commit_comment_thread
(** @canonical Github_graphql.Commit_comment_thread.t *)

type commit_contributions_by_repository
(** @canonical Github_graphql.Commit_contributions_by_repository.t *)

type commit_edge
(** @canonical Github_graphql.Commit_edge.t *)

type commit_message_pattern_parameters
(** @canonical Github_graphql.Commit_message_pattern_parameters.t *)

type committer_email_pattern_parameters
(** @canonical Github_graphql.Committer_email_pattern_parameters.t *)

type comparison
(** @canonical Github_graphql.Comparison.t *)

type connected_event
(** @canonical Github_graphql.Connected_event.t *)

type content_warning
(** @canonical Github_graphql.Content_warning.t *)

type contributing_guidelines
(** @canonical Github_graphql.Contributing_guidelines.t *)

type contribution
(** @canonical Github_graphql.Contribution.t *)

type contribution_calendar
(** @canonical Github_graphql.Contribution_calendar.t *)

type contribution_calendar_day
(** @canonical Github_graphql.Contribution_calendar_day.t *)

type contribution_calendar_month
(** @canonical Github_graphql.Contribution_calendar_month.t *)

type contribution_calendar_week
(** @canonical Github_graphql.Contribution_calendar_week.t *)

type contributions_collection
(** @canonical Github_graphql.Contributions_collection.t *)

type convert_project_card_note_to_issue_payload
(** @canonical Github_graphql.Convert_project_card_note_to_issue_payload.t *)

type convert_project_v2_draft_issue_item_to_issue_payload
(** @canonical Github_graphql.Convert_project_v2_draft_issue_item_to_issue_payload.t *)

type convert_pull_request_to_draft_payload
(** @canonical Github_graphql.Convert_pull_request_to_draft_payload.t *)

type convert_to_draft_event
(** @canonical Github_graphql.Convert_to_draft_event.t *)

type converted_from_draft_event
(** @canonical Github_graphql.Converted_from_draft_event.t *)

type converted_note_to_issue_event
(** @canonical Github_graphql.Converted_note_to_issue_event.t *)

type converted_to_discussion_event
(** @canonical Github_graphql.Converted_to_discussion_event.t *)

type copilot_code_review_parameters
(** @canonical Github_graphql.Copilot_code_review_parameters.t *)

type copilot_code_review_source
(** @canonical Github_graphql.Copilot_code_review_source.t *)

type copilot_endpoints
(** @canonical Github_graphql.Copilot_endpoints.t *)

type copy_project_v2_payload
(** @canonical Github_graphql.Copy_project_v2_payload.t *)

type create_attribution_invitation_payload
(** @canonical Github_graphql.Create_attribution_invitation_payload.t *)

type create_branch_protection_rule_payload
(** @canonical Github_graphql.Create_branch_protection_rule_payload.t *)

type create_check_run_payload
(** @canonical Github_graphql.Create_check_run_payload.t *)

type create_check_suite_payload
(** @canonical Github_graphql.Create_check_suite_payload.t *)

type create_commit_on_branch_payload
(** @canonical Github_graphql.Create_commit_on_branch_payload.t *)

type create_deployment_payload
(** @canonical Github_graphql.Create_deployment_payload.t *)

type create_deployment_status_payload
(** @canonical Github_graphql.Create_deployment_status_payload.t *)

type create_discussion_payload
(** @canonical Github_graphql.Create_discussion_payload.t *)

type create_enterprise_organization_payload
(** @canonical Github_graphql.Create_enterprise_organization_payload.t *)

type create_environment_payload
(** @canonical Github_graphql.Create_environment_payload.t *)

type create_ip_allow_list_entry_payload
(** @canonical Github_graphql.Create_ip_allow_list_entry_payload.t *)

type create_issue_field_payload
(** @canonical Github_graphql.Create_issue_field_payload.t *)

type create_issue_field_value_payload
(** @canonical Github_graphql.Create_issue_field_value_payload.t *)

type create_issue_payload
(** @canonical Github_graphql.Create_issue_payload.t *)

type create_issue_type_payload
(** @canonical Github_graphql.Create_issue_type_payload.t *)

type create_label_payload
(** @canonical Github_graphql.Create_label_payload.t *)

type create_linked_branch_payload
(** @canonical Github_graphql.Create_linked_branch_payload.t *)

type create_migration_source_payload
(** @canonical Github_graphql.Create_migration_source_payload.t *)

type create_project_payload
(** @canonical Github_graphql.Create_project_payload.t *)

type create_project_v2_field_payload
(** @canonical Github_graphql.Create_project_v2_field_payload.t *)

type create_project_v2_issue_field_payload
(** @canonical Github_graphql.Create_project_v2_issue_field_payload.t *)

type create_project_v2_payload
(** @canonical Github_graphql.Create_project_v2_payload.t *)

type create_project_v2_status_update_payload
(** @canonical Github_graphql.Create_project_v2_status_update_payload.t *)

type create_project_v2_view_payload
(** @canonical Github_graphql.Create_project_v2_view_payload.t *)

type create_pull_request_payload
(** @canonical Github_graphql.Create_pull_request_payload.t *)

type create_ref_payload
(** @canonical Github_graphql.Create_ref_payload.t *)

type create_repository_custom_property_payload
(** @canonical Github_graphql.Create_repository_custom_property_payload.t *)

type create_repository_payload
(** @canonical Github_graphql.Create_repository_payload.t *)

type create_repository_ruleset_payload
(** @canonical Github_graphql.Create_repository_ruleset_payload.t *)

type create_sponsors_listing_payload
(** @canonical Github_graphql.Create_sponsors_listing_payload.t *)

type create_sponsors_tier_payload
(** @canonical Github_graphql.Create_sponsors_tier_payload.t *)

type create_sponsorship_payload
(** @canonical Github_graphql.Create_sponsorship_payload.t *)

type create_sponsorships_payload
(** @canonical Github_graphql.Create_sponsorships_payload.t *)

type create_user_list_payload
(** @canonical Github_graphql.Create_user_list_payload.t *)

type created_commit_contribution
(** @canonical Github_graphql.Created_commit_contribution.t *)

type created_commit_contribution_edge
(** @canonical Github_graphql.Created_commit_contribution_edge.t *)

type created_issue_contribution
(** @canonical Github_graphql.Created_issue_contribution.t *)

type created_issue_contribution_edge
(** @canonical Github_graphql.Created_issue_contribution_edge.t *)

type created_issue_or_restricted_contribution
(** @canonical Github_graphql.Created_issue_or_restricted_contribution.t *)

type created_pull_request_contribution
(** @canonical Github_graphql.Created_pull_request_contribution.t *)

type created_pull_request_contribution_edge
(** @canonical Github_graphql.Created_pull_request_contribution_edge.t *)

type created_pull_request_or_restricted_contribution
(** @canonical Github_graphql.Created_pull_request_or_restricted_contribution.t *)

type created_pull_request_review_contribution
(** @canonical Github_graphql.Created_pull_request_review_contribution.t *)

type created_pull_request_review_contribution_edge
(** @canonical Github_graphql.Created_pull_request_review_contribution_edge.t *)

type created_repository_contribution
(** @canonical Github_graphql.Created_repository_contribution.t *)

type created_repository_contribution_edge
(** @canonical Github_graphql.Created_repository_contribution_edge.t *)

type created_repository_or_restricted_contribution
(** @canonical Github_graphql.Created_repository_or_restricted_contribution.t *)

type cross_referenced_event
(** @canonical Github_graphql.Cross_referenced_event.t *)

type custom_property_source
(** @canonical Github_graphql.Custom_property_source.t *)

type cvss_severities
(** @canonical Github_graphql.Cvss_severities.t *)

type decline_topic_suggestion_payload
(** @canonical Github_graphql.Decline_topic_suggestion_payload.t *)

type deletable
(** @canonical Github_graphql.Deletable.t *)

type delete_branch_protection_rule_payload
(** @canonical Github_graphql.Delete_branch_protection_rule_payload.t *)

type delete_deployment_payload
(** @canonical Github_graphql.Delete_deployment_payload.t *)

type delete_discussion_comment_payload
(** @canonical Github_graphql.Delete_discussion_comment_payload.t *)

type delete_discussion_payload
(** @canonical Github_graphql.Delete_discussion_payload.t *)

type delete_environment_payload
(** @canonical Github_graphql.Delete_environment_payload.t *)

type delete_ip_allow_list_entry_payload
(** @canonical Github_graphql.Delete_ip_allow_list_entry_payload.t *)

type delete_issue_comment_payload
(** @canonical Github_graphql.Delete_issue_comment_payload.t *)

type delete_issue_field_payload
(** @canonical Github_graphql.Delete_issue_field_payload.t *)

type delete_issue_field_value_payload
(** @canonical Github_graphql.Delete_issue_field_value_payload.t *)

type delete_issue_payload
(** @canonical Github_graphql.Delete_issue_payload.t *)

type delete_issue_type_payload
(** @canonical Github_graphql.Delete_issue_type_payload.t *)

type delete_label_payload
(** @canonical Github_graphql.Delete_label_payload.t *)

type delete_linked_branch_payload
(** @canonical Github_graphql.Delete_linked_branch_payload.t *)

type delete_package_version_payload
(** @canonical Github_graphql.Delete_package_version_payload.t *)

type delete_project_card_payload
(** @canonical Github_graphql.Delete_project_card_payload.t *)

type delete_project_column_payload
(** @canonical Github_graphql.Delete_project_column_payload.t *)

type delete_project_payload
(** @canonical Github_graphql.Delete_project_payload.t *)

type delete_project_v2_field_payload
(** @canonical Github_graphql.Delete_project_v2_field_payload.t *)

type delete_project_v2_item_payload
(** @canonical Github_graphql.Delete_project_v2_item_payload.t *)

type delete_project_v2_payload
(** @canonical Github_graphql.Delete_project_v2_payload.t *)

type delete_project_v2_status_update_payload
(** @canonical Github_graphql.Delete_project_v2_status_update_payload.t *)

type delete_project_v2_view_payload
(** @canonical Github_graphql.Delete_project_v2_view_payload.t *)

type delete_project_v2_workflow_payload
(** @canonical Github_graphql.Delete_project_v2_workflow_payload.t *)

type delete_pull_request_review_comment_payload
(** @canonical Github_graphql.Delete_pull_request_review_comment_payload.t *)

type delete_pull_request_review_payload
(** @canonical Github_graphql.Delete_pull_request_review_payload.t *)

type delete_ref_payload
(** @canonical Github_graphql.Delete_ref_payload.t *)

type delete_repository_custom_property_payload
(** @canonical Github_graphql.Delete_repository_custom_property_payload.t *)

type delete_repository_ruleset_payload
(** @canonical Github_graphql.Delete_repository_ruleset_payload.t *)

type delete_user_list_payload
(** @canonical Github_graphql.Delete_user_list_payload.t *)

type delete_verifiable_domain_payload
(** @canonical Github_graphql.Delete_verifiable_domain_payload.t *)

type demilestoned_event
(** @canonical Github_graphql.Demilestoned_event.t *)

type dependabot_update
(** @canonical Github_graphql.Dependabot_update.t *)

type dependabot_update_error
(** @canonical Github_graphql.Dependabot_update_error.t *)

type dependency_graph_dependency
(** @canonical Github_graphql.Dependency_graph_dependency.t *)

type dependency_graph_dependency_edge
(** @canonical Github_graphql.Dependency_graph_dependency_edge.t *)

type dependency_graph_manifest
(** @canonical Github_graphql.Dependency_graph_manifest.t *)

type dependency_graph_manifest_edge
(** @canonical Github_graphql.Dependency_graph_manifest_edge.t *)

type deploy_key
(** @canonical Github_graphql.Deploy_key.t *)

type deploy_key_edge
(** @canonical Github_graphql.Deploy_key_edge.t *)

type deployed_event
(** @canonical Github_graphql.Deployed_event.t *)

type deployment
(** @canonical Github_graphql.Deployment.t *)

type deployment_edge
(** @canonical Github_graphql.Deployment_edge.t *)

type deployment_environment_changed_event
(** @canonical Github_graphql.Deployment_environment_changed_event.t *)

type deployment_protection_rule
(** @canonical Github_graphql.Deployment_protection_rule.t *)

type deployment_protection_rule_edge
(** @canonical Github_graphql.Deployment_protection_rule_edge.t *)

type deployment_request
(** @canonical Github_graphql.Deployment_request.t *)

type deployment_request_edge
(** @canonical Github_graphql.Deployment_request_edge.t *)

type deployment_review
(** @canonical Github_graphql.Deployment_review.t *)

type deployment_review_edge
(** @canonical Github_graphql.Deployment_review_edge.t *)

type deployment_reviewer
(** @canonical Github_graphql.Deployment_reviewer.t *)

type deployment_reviewer_edge
(** @canonical Github_graphql.Deployment_reviewer_edge.t *)

type deployment_status
(** @canonical Github_graphql.Deployment_status.t *)

type deployment_status_edge
(** @canonical Github_graphql.Deployment_status_edge.t *)

type dequeue_pull_request_payload
(** @canonical Github_graphql.Dequeue_pull_request_payload.t *)

type disable_pull_request_auto_merge_payload
(** @canonical Github_graphql.Disable_pull_request_auto_merge_payload.t *)

type disconnected_event
(** @canonical Github_graphql.Disconnected_event.t *)

type discussion
(** @canonical Github_graphql.Discussion.t *)

type discussion_category
(** @canonical Github_graphql.Discussion_category.t *)

type discussion_category_edge
(** @canonical Github_graphql.Discussion_category_edge.t *)

type discussion_comment
(** @canonical Github_graphql.Discussion_comment.t *)

type discussion_comment_edge
(** @canonical Github_graphql.Discussion_comment_edge.t *)

type discussion_edge
(** @canonical Github_graphql.Discussion_edge.t *)

type discussion_poll
(** @canonical Github_graphql.Discussion_poll.t *)

type discussion_poll_option
(** @canonical Github_graphql.Discussion_poll_option.t *)

type discussion_poll_option_edge
(** @canonical Github_graphql.Discussion_poll_option_edge.t *)

type dismiss_pull_request_review_payload
(** @canonical Github_graphql.Dismiss_pull_request_review_payload.t *)

type dismiss_repository_vulnerability_alert_payload
(** @canonical Github_graphql.Dismiss_repository_vulnerability_alert_payload.t *)

type dismissal_restriction
(** @canonical Github_graphql.Dismissal_restriction.t *)

type draft_issue
(** @canonical Github_graphql.Draft_issue.t *)

type epss
(** @canonical Github_graphql.Epss.t *)

type enable_pull_request_auto_merge_payload
(** @canonical Github_graphql.Enable_pull_request_auto_merge_payload.t *)

type enqueue_pull_request_payload
(** @canonical Github_graphql.Enqueue_pull_request_payload.t *)

type enterprise
(** @canonical Github_graphql.Enterprise.t *)

type enterprise_administrator_edge
(** @canonical Github_graphql.Enterprise_administrator_edge.t *)

type enterprise_administrator_invitation
(** @canonical Github_graphql.Enterprise_administrator_invitation.t *)

type enterprise_administrator_invitation_edge
(** @canonical Github_graphql.Enterprise_administrator_invitation_edge.t *)

type enterprise_audit_entry_data
(** @canonical Github_graphql.Enterprise_audit_entry_data.t *)

type enterprise_billing_info
(** @canonical Github_graphql.Enterprise_billing_info.t *)

type enterprise_copilot_code_review_policy
(** @canonical Github_graphql.Enterprise_copilot_code_review_policy.t *)

type enterprise_edge
(** @canonical Github_graphql.Enterprise_edge.t *)

type enterprise_failed_invitation_edge
(** @canonical Github_graphql.Enterprise_failed_invitation_edge.t *)

type enterprise_identity_provider
(** @canonical Github_graphql.Enterprise_identity_provider.t *)

type enterprise_member
(** @canonical Github_graphql.Enterprise_member.t *)

type enterprise_member_edge
(** @canonical Github_graphql.Enterprise_member_edge.t *)

type enterprise_member_invitation
(** @canonical Github_graphql.Enterprise_member_invitation.t *)

type enterprise_member_invitation_edge
(** @canonical Github_graphql.Enterprise_member_invitation_edge.t *)

type enterprise_organization_membership_edge
(** @canonical Github_graphql.Enterprise_organization_membership_edge.t *)

type enterprise_outside_collaborator_edge
(** @canonical Github_graphql.Enterprise_outside_collaborator_edge.t *)

type enterprise_owner_info
(** @canonical Github_graphql.Enterprise_owner_info.t *)

type enterprise_pending_member_invitation_edge
(** @canonical Github_graphql.Enterprise_pending_member_invitation_edge.t *)

type enterprise_repository_info
(** @canonical Github_graphql.Enterprise_repository_info.t *)

type enterprise_repository_info_edge
(** @canonical Github_graphql.Enterprise_repository_info_edge.t *)

type enterprise_server_installation
(** @canonical Github_graphql.Enterprise_server_installation.t *)

type enterprise_server_installation_edge
(** @canonical Github_graphql.Enterprise_server_installation_edge.t *)

type enterprise_server_installation_membership_edge
(** @canonical Github_graphql.Enterprise_server_installation_membership_edge.t *)

type enterprise_server_user_account
(** @canonical Github_graphql.Enterprise_server_user_account.t *)

type enterprise_server_user_account_edge
(** @canonical Github_graphql.Enterprise_server_user_account_edge.t *)

type enterprise_server_user_account_email
(** @canonical Github_graphql.Enterprise_server_user_account_email.t *)

type enterprise_server_user_account_email_edge
(** @canonical Github_graphql.Enterprise_server_user_account_email_edge.t *)

type enterprise_server_user_accounts_upload
(** @canonical Github_graphql.Enterprise_server_user_accounts_upload.t *)

type enterprise_server_user_accounts_upload_edge
(** @canonical Github_graphql.Enterprise_server_user_accounts_upload_edge.t *)

type enterprise_team
(** @canonical Github_graphql.Enterprise_team.t *)

type enterprise_team_assigned_organization_edge
(** @canonical Github_graphql.Enterprise_team_assigned_organization_edge.t *)

type enterprise_team_edge
(** @canonical Github_graphql.Enterprise_team_edge.t *)

type enterprise_team_member_edge
(** @canonical Github_graphql.Enterprise_team_member_edge.t *)

type enterprise_user_account
(** @canonical Github_graphql.Enterprise_user_account.t *)

type environment
(** @canonical Github_graphql.Environment.t *)

type environment_edge
(** @canonical Github_graphql.Environment_edge.t *)

type external_identity
(** @canonical Github_graphql.External_identity.t *)

type external_identity_attribute
(** @canonical Github_graphql.External_identity_attribute.t *)

type external_identity_edge
(** @canonical Github_graphql.External_identity_edge.t *)

type external_identity_saml_attributes
(** @canonical Github_graphql.External_identity_saml_attributes.t *)

type external_identity_scim_attributes
(** @canonical Github_graphql.External_identity_scim_attributes.t *)

type file_extension_restriction_parameters
(** @canonical Github_graphql.File_extension_restriction_parameters.t *)

type file_path_restriction_parameters
(** @canonical Github_graphql.File_path_restriction_parameters.t *)

type follow_organization_payload
(** @canonical Github_graphql.Follow_organization_payload.t *)

type follow_user_payload
(** @canonical Github_graphql.Follow_user_payload.t *)

type funding_link
(** @canonical Github_graphql.Funding_link.t *)

type generic_hovercard_context
(** @canonical Github_graphql.Generic_hovercard_context.t *)

type gist
(** @canonical Github_graphql.Gist.t *)

type gist_comment
(** @canonical Github_graphql.Gist_comment.t *)

type gist_comment_edge
(** @canonical Github_graphql.Gist_comment_edge.t *)

type gist_edge
(** @canonical Github_graphql.Gist_edge.t *)

type gist_file
(** @canonical Github_graphql.Gist_file.t *)

type git_actor
(** @canonical Github_graphql.Git_actor.t *)

type git_actor_edge
(** @canonical Github_graphql.Git_actor_edge.t *)

type git_hub_metadata
(** @canonical Github_graphql.Git_hub_metadata.t *)

type git_object
(** @canonical Github_graphql.Git_object.t *)

type git_signature
(** @canonical Github_graphql.Git_signature.t *)

type gpg_signature
(** @canonical Github_graphql.Gpg_signature.t *)

type grant_enterprise_organizations_migrator_role_payload
(** @canonical Github_graphql.Grant_enterprise_organizations_migrator_role_payload.t *)

type grant_migrator_role_payload
(** @canonical Github_graphql.Grant_migrator_role_payload.t *)

type head_ref_deleted_event
(** @canonical Github_graphql.Head_ref_deleted_event.t *)

type head_ref_force_pushed_event
(** @canonical Github_graphql.Head_ref_force_pushed_event.t *)

type head_ref_restored_event
(** @canonical Github_graphql.Head_ref_restored_event.t *)

type hovercard
(** @canonical Github_graphql.Hovercard.t *)

type hovercard_context
(** @canonical Github_graphql.Hovercard_context.t *)

type import_project_payload
(** @canonical Github_graphql.Import_project_payload.t *)

type invite_enterprise_admin_payload
(** @canonical Github_graphql.Invite_enterprise_admin_payload.t *)

type invite_enterprise_member_payload
(** @canonical Github_graphql.Invite_enterprise_member_payload.t *)

type ip_allow_list_entry
(** @canonical Github_graphql.Ip_allow_list_entry.t *)

type ip_allow_list_entry_edge
(** @canonical Github_graphql.Ip_allow_list_entry_edge.t *)

type ip_allow_list_owner
(** @canonical Github_graphql.Ip_allow_list_owner.t *)

type issue
(** @canonical Github_graphql.Issue.t *)

type issue_comment
(** @canonical Github_graphql.Issue_comment.t *)

type issue_comment_edge
(** @canonical Github_graphql.Issue_comment_edge.t *)

type issue_comment_pinned_event
(** @canonical Github_graphql.Issue_comment_pinned_event.t *)

type issue_comment_unpinned_event
(** @canonical Github_graphql.Issue_comment_unpinned_event.t *)

type issue_contributions_by_repository
(** @canonical Github_graphql.Issue_contributions_by_repository.t *)

type issue_dependencies_summary
(** @canonical Github_graphql.Issue_dependencies_summary.t *)

type issue_edge
(** @canonical Github_graphql.Issue_edge.t *)

type issue_field_added_event
(** @canonical Github_graphql.Issue_field_added_event.t *)

type issue_field_changed_event
(** @canonical Github_graphql.Issue_field_changed_event.t *)

type issue_field_common
(** @canonical Github_graphql.Issue_field_common.t *)

type issue_field_date
(** @canonical Github_graphql.Issue_field_date.t *)

type issue_field_date_value
(** @canonical Github_graphql.Issue_field_date_value.t *)

type issue_field_multi_select
(** @canonical Github_graphql.Issue_field_multi_select.t *)

type issue_field_multi_select_value
(** @canonical Github_graphql.Issue_field_multi_select_value.t *)

type issue_field_number
(** @canonical Github_graphql.Issue_field_number.t *)

type issue_field_number_value
(** @canonical Github_graphql.Issue_field_number_value.t *)

type issue_field_removed_event
(** @canonical Github_graphql.Issue_field_removed_event.t *)

type issue_field_single_select
(** @canonical Github_graphql.Issue_field_single_select.t *)

type issue_field_single_select_option
(** @canonical Github_graphql.Issue_field_single_select_option.t *)

type issue_field_single_select_value
(** @canonical Github_graphql.Issue_field_single_select_value.t *)

type issue_field_text
(** @canonical Github_graphql.Issue_field_text.t *)

type issue_field_text_value
(** @canonical Github_graphql.Issue_field_text_value.t *)

type issue_field_timeline_option
(** @canonical Github_graphql.Issue_field_timeline_option.t *)

type issue_field_value
(** @canonical Github_graphql.Issue_field_value.t *)

type issue_field_value_common
(** @canonical Github_graphql.Issue_field_value_common.t *)

type issue_field_value_edge
(** @canonical Github_graphql.Issue_field_value_edge.t *)

type issue_fields
(** @canonical Github_graphql.Issue_fields.t *)

type issue_fields_edge
(** @canonical Github_graphql.Issue_fields_edge.t *)

type issue_or_pull_request
(** @canonical Github_graphql.Issue_or_pull_request.t *)

type issue_template
(** @canonical Github_graphql.Issue_template.t *)

type issue_timeline_item
(** @canonical Github_graphql.Issue_timeline_item.t *)

type issue_timeline_item_edge
(** @canonical Github_graphql.Issue_timeline_item_edge.t *)

type issue_timeline_items
(** @canonical Github_graphql.Issue_timeline_items.t *)

type issue_timeline_items_edge
(** @canonical Github_graphql.Issue_timeline_items_edge.t *)

type issue_type
(** @canonical Github_graphql.Issue_type.t *)

type issue_type_added_event
(** @canonical Github_graphql.Issue_type_added_event.t *)

type issue_type_changed_event
(** @canonical Github_graphql.Issue_type_changed_event.t *)

type issue_type_edge
(** @canonical Github_graphql.Issue_type_edge.t *)

type issue_type_removed_event
(** @canonical Github_graphql.Issue_type_removed_event.t *)

type issue_update_intent
(** @canonical Github_graphql.Issue_update_intent.t *)

type joined_git_hub_contribution
(** @canonical Github_graphql.Joined_git_hub_contribution.t *)

type label
(** @canonical Github_graphql.Label.t *)

type label_edge
(** @canonical Github_graphql.Label_edge.t *)

type labelable
(** @canonical Github_graphql.Labelable.t *)

type labeled_event
(** @canonical Github_graphql.Labeled_event.t *)

type language
(** @canonical Github_graphql.Language.t *)

type language_edge
(** @canonical Github_graphql.Language_edge.t *)

type license
(** @canonical Github_graphql.License.t *)

type license_rule
(** @canonical Github_graphql.License_rule.t *)

type link_project_v2_to_repository_payload
(** @canonical Github_graphql.Link_project_v2_to_repository_payload.t *)

type link_project_v2_to_team_payload
(** @canonical Github_graphql.Link_project_v2_to_team_payload.t *)

type link_repository_to_project_payload
(** @canonical Github_graphql.Link_repository_to_project_payload.t *)

type linked_branch
(** @canonical Github_graphql.Linked_branch.t *)

type linked_branch_edge
(** @canonical Github_graphql.Linked_branch_edge.t *)

type lock_lockable_payload
(** @canonical Github_graphql.Lock_lockable_payload.t *)

type lockable
(** @canonical Github_graphql.Lockable.t *)

type locked_event
(** @canonical Github_graphql.Locked_event.t *)

type mannequin
(** @canonical Github_graphql.Mannequin.t *)

type mannequin_edge
(** @canonical Github_graphql.Mannequin_edge.t *)

type mark_discussion_comment_as_answer_payload
(** @canonical Github_graphql.Mark_discussion_comment_as_answer_payload.t *)

type mark_file_as_viewed_payload
(** @canonical Github_graphql.Mark_file_as_viewed_payload.t *)

type mark_project_v2_as_template_payload
(** @canonical Github_graphql.Mark_project_v2_as_template_payload.t *)

type mark_pull_request_ready_for_review_payload
(** @canonical Github_graphql.Mark_pull_request_ready_for_review_payload.t *)

type marked_as_duplicate_event
(** @canonical Github_graphql.Marked_as_duplicate_event.t *)

type marketplace_category
(** @canonical Github_graphql.Marketplace_category.t *)

type marketplace_listing
(** @canonical Github_graphql.Marketplace_listing.t *)

type marketplace_listing_edge
(** @canonical Github_graphql.Marketplace_listing_edge.t *)

type max_file_path_length_parameters
(** @canonical Github_graphql.Max_file_path_length_parameters.t *)

type max_file_size_parameters
(** @canonical Github_graphql.Max_file_size_parameters.t *)

type member_feature_request_notification
(** @canonical Github_graphql.Member_feature_request_notification.t *)

type member_statusable
(** @canonical Github_graphql.Member_statusable.t *)

type members_can_delete_repos_clear_audit_entry
(** @canonical Github_graphql.Members_can_delete_repos_clear_audit_entry.t *)

type members_can_delete_repos_disable_audit_entry
(** @canonical Github_graphql.Members_can_delete_repos_disable_audit_entry.t *)

type members_can_delete_repos_enable_audit_entry
(** @canonical Github_graphql.Members_can_delete_repos_enable_audit_entry.t *)

type mentioned_event
(** @canonical Github_graphql.Mentioned_event.t *)

type merge_branch_payload
(** @canonical Github_graphql.Merge_branch_payload.t *)

type merge_pull_request_payload
(** @canonical Github_graphql.Merge_pull_request_payload.t *)

type merge_queue
(** @canonical Github_graphql.Merge_queue.t *)

type merge_queue_configuration
(** @canonical Github_graphql.Merge_queue_configuration.t *)

type merge_queue_entry
(** @canonical Github_graphql.Merge_queue_entry.t *)

type merge_queue_entry_edge
(** @canonical Github_graphql.Merge_queue_entry_edge.t *)

type merge_queue_parameters
(** @canonical Github_graphql.Merge_queue_parameters.t *)

type merged_event
(** @canonical Github_graphql.Merged_event.t *)

type migration
(** @canonical Github_graphql.Migration.t *)

type migration_source
(** @canonical Github_graphql.Migration_source.t *)

type milestone
(** @canonical Github_graphql.Milestone.t *)

type milestone_edge
(** @canonical Github_graphql.Milestone_edge.t *)

type milestone_item
(** @canonical Github_graphql.Milestone_item.t *)

type milestoned_event
(** @canonical Github_graphql.Milestoned_event.t *)

type minimizable
(** @canonical Github_graphql.Minimizable.t *)

type minimize_comment_payload
(** @canonical Github_graphql.Minimize_comment_payload.t *)

type move_project_card_payload
(** @canonical Github_graphql.Move_project_card_payload.t *)

type move_project_column_payload
(** @canonical Github_graphql.Move_project_column_payload.t *)

type moved_columns_in_project_event
(** @canonical Github_graphql.Moved_columns_in_project_event.t *)

type node
(** @canonical Github_graphql.Node.t *)

type oidc_provider
(** @canonical Github_graphql.Oidc_provider.t *)

type oauth_application_audit_entry_data
(** @canonical Github_graphql.Oauth_application_audit_entry_data.t *)

type oauth_application_create_audit_entry
(** @canonical Github_graphql.Oauth_application_create_audit_entry.t *)

type org_add_billing_manager_audit_entry
(** @canonical Github_graphql.Org_add_billing_manager_audit_entry.t *)

type org_add_member_audit_entry
(** @canonical Github_graphql.Org_add_member_audit_entry.t *)

type org_block_user_audit_entry
(** @canonical Github_graphql.Org_block_user_audit_entry.t *)

type org_config_disable_collaborators_only_audit_entry
(** @canonical Github_graphql.Org_config_disable_collaborators_only_audit_entry.t *)

type org_config_enable_collaborators_only_audit_entry
(** @canonical Github_graphql.Org_config_enable_collaborators_only_audit_entry.t *)

type org_create_audit_entry
(** @canonical Github_graphql.Org_create_audit_entry.t *)

type org_disable_oauth_app_restrictions_audit_entry
(** @canonical Github_graphql.Org_disable_oauth_app_restrictions_audit_entry.t *)

type org_disable_saml_audit_entry
(** @canonical Github_graphql.Org_disable_saml_audit_entry.t *)

type org_disable_two_factor_requirement_audit_entry
(** @canonical Github_graphql.Org_disable_two_factor_requirement_audit_entry.t *)

type org_enable_oauth_app_restrictions_audit_entry
(** @canonical Github_graphql.Org_enable_oauth_app_restrictions_audit_entry.t *)

type org_enable_saml_audit_entry
(** @canonical Github_graphql.Org_enable_saml_audit_entry.t *)

type org_enable_two_factor_requirement_audit_entry
(** @canonical Github_graphql.Org_enable_two_factor_requirement_audit_entry.t *)

type org_invite_member_audit_entry
(** @canonical Github_graphql.Org_invite_member_audit_entry.t *)

type org_invite_to_business_audit_entry
(** @canonical Github_graphql.Org_invite_to_business_audit_entry.t *)

type org_oauth_app_access_approved_audit_entry
(** @canonical Github_graphql.Org_oauth_app_access_approved_audit_entry.t *)

type org_oauth_app_access_blocked_audit_entry
(** @canonical Github_graphql.Org_oauth_app_access_blocked_audit_entry.t *)

type org_oauth_app_access_denied_audit_entry
(** @canonical Github_graphql.Org_oauth_app_access_denied_audit_entry.t *)

type org_oauth_app_access_requested_audit_entry
(** @canonical Github_graphql.Org_oauth_app_access_requested_audit_entry.t *)

type org_oauth_app_access_unblocked_audit_entry
(** @canonical Github_graphql.Org_oauth_app_access_unblocked_audit_entry.t *)

type org_remove_billing_manager_audit_entry
(** @canonical Github_graphql.Org_remove_billing_manager_audit_entry.t *)

type org_remove_member_audit_entry
(** @canonical Github_graphql.Org_remove_member_audit_entry.t *)

type org_remove_outside_collaborator_audit_entry
(** @canonical Github_graphql.Org_remove_outside_collaborator_audit_entry.t *)

type org_restore_member_audit_entry
(** @canonical Github_graphql.Org_restore_member_audit_entry.t *)

type org_restore_member_audit_entry_membership
(** @canonical Github_graphql.Org_restore_member_audit_entry_membership.t *)

type org_restore_member_membership_organization_audit_entry_data
(** @canonical Github_graphql.Org_restore_member_membership_organization_audit_entry_data.t *)

type org_restore_member_membership_repository_audit_entry_data
(** @canonical Github_graphql.Org_restore_member_membership_repository_audit_entry_data.t *)

type org_restore_member_membership_team_audit_entry_data
(** @canonical Github_graphql.Org_restore_member_membership_team_audit_entry_data.t *)

type org_unblock_user_audit_entry
(** @canonical Github_graphql.Org_unblock_user_audit_entry.t *)

type org_update_default_repository_permission_audit_entry
(** @canonical Github_graphql.Org_update_default_repository_permission_audit_entry.t *)

type org_update_member_audit_entry
(** @canonical Github_graphql.Org_update_member_audit_entry.t *)

type org_update_member_repository_creation_permission_audit_entry
(** @canonical Github_graphql.Org_update_member_repository_creation_permission_audit_entry.t *)

type org_update_member_repository_invitation_permission_audit_entry
(** @canonical Github_graphql.Org_update_member_repository_invitation_permission_audit_entry.t *)

type organization
(** @canonical Github_graphql.Organization.t *)

type organization_audit_entry
(** @canonical Github_graphql.Organization_audit_entry.t *)

type organization_audit_entry_data
(** @canonical Github_graphql.Organization_audit_entry_data.t *)

type organization_audit_entry_edge
(** @canonical Github_graphql.Organization_audit_entry_edge.t *)

type organization_copilot_code_review_default_effort
(** @canonical Github_graphql.Organization_copilot_code_review_default_effort.t *)

type organization_copilot_code_review_policy
(** @canonical Github_graphql.Organization_copilot_code_review_policy.t *)

type organization_copilot_code_review_runner_configuration
(** @canonical Github_graphql.Organization_copilot_code_review_runner_configuration.t *)

type organization_copilot_code_review_settings
(** @canonical Github_graphql.Organization_copilot_code_review_settings.t *)

type organization_edge
(** @canonical Github_graphql.Organization_edge.t *)

type organization_enterprise_owner_edge
(** @canonical Github_graphql.Organization_enterprise_owner_edge.t *)

type organization_identity_provider
(** @canonical Github_graphql.Organization_identity_provider.t *)

type organization_invitation
(** @canonical Github_graphql.Organization_invitation.t *)

type organization_invitation_edge
(** @canonical Github_graphql.Organization_invitation_edge.t *)

type organization_member_edge
(** @canonical Github_graphql.Organization_member_edge.t *)

type organization_migration
(** @canonical Github_graphql.Organization_migration.t *)

type organization_or_user
(** @canonical Github_graphql.Organization_or_user.t *)

type organization_property_condition_target
(** @canonical Github_graphql.Organization_property_condition_target.t *)

type organization_property_target_definition
(** @canonical Github_graphql.Organization_property_target_definition.t *)

type organization_teams_hovercard_context
(** @canonical Github_graphql.Organization_teams_hovercard_context.t *)

type organizations_hovercard_context
(** @canonical Github_graphql.Organizations_hovercard_context.t *)

type package
(** @canonical Github_graphql.Package.t *)

type package_edge
(** @canonical Github_graphql.Package_edge.t *)

type package_file
(** @canonical Github_graphql.Package_file.t *)

type package_file_edge
(** @canonical Github_graphql.Package_file_edge.t *)

type package_owner
(** @canonical Github_graphql.Package_owner.t *)

type package_statistics
(** @canonical Github_graphql.Package_statistics.t *)

type package_tag
(** @canonical Github_graphql.Package_tag.t *)

type package_version
(** @canonical Github_graphql.Package_version.t *)

type package_version_edge
(** @canonical Github_graphql.Package_version_edge.t *)

type package_version_statistics
(** @canonical Github_graphql.Package_version_statistics.t *)

type page_info
(** @canonical Github_graphql.Page_info.t *)

type parent_issue_added_event
(** @canonical Github_graphql.Parent_issue_added_event.t *)

type parent_issue_removed_event
(** @canonical Github_graphql.Parent_issue_removed_event.t *)

type pending_assignee_suggestion
(** @canonical Github_graphql.Pending_assignee_suggestion.t *)

type pending_close_suggestion
(** @canonical Github_graphql.Pending_close_suggestion.t *)

type pending_field_suggestion
(** @canonical Github_graphql.Pending_field_suggestion.t *)

type pending_issue_suggestion
(** @canonical Github_graphql.Pending_issue_suggestion.t *)

type pending_label_suggestion
(** @canonical Github_graphql.Pending_label_suggestion.t *)

type pending_type_suggestion
(** @canonical Github_graphql.Pending_type_suggestion.t *)

type permission_granter
(** @canonical Github_graphql.Permission_granter.t *)

type permission_source
(** @canonical Github_graphql.Permission_source.t *)

type pin_environment_payload
(** @canonical Github_graphql.Pin_environment_payload.t *)

type pin_issue_comment_payload
(** @canonical Github_graphql.Pin_issue_comment_payload.t *)

type pin_issue_payload
(** @canonical Github_graphql.Pin_issue_payload.t *)

type pinnable
(** @canonical Github_graphql.Pinnable.t *)

type pinnable_item
(** @canonical Github_graphql.Pinnable_item.t *)

type pinnable_item_edge
(** @canonical Github_graphql.Pinnable_item_edge.t *)

type pinned_discussion
(** @canonical Github_graphql.Pinned_discussion.t *)

type pinned_discussion_edge
(** @canonical Github_graphql.Pinned_discussion_edge.t *)

type pinned_environment
(** @canonical Github_graphql.Pinned_environment.t *)

type pinned_environment_edge
(** @canonical Github_graphql.Pinned_environment_edge.t *)

type pinned_event
(** @canonical Github_graphql.Pinned_event.t *)

type pinned_issue
(** @canonical Github_graphql.Pinned_issue.t *)

type pinned_issue_comment
(** @canonical Github_graphql.Pinned_issue_comment.t *)

type pinned_issue_edge
(** @canonical Github_graphql.Pinned_issue_edge.t *)

type planning_status
(** @canonical Github_graphql.Planning_status.t *)

type planning_status_category
(** @canonical Github_graphql.Planning_status_category.t *)

type planning_status_edge
(** @canonical Github_graphql.Planning_status_edge.t *)

type private_repository_forking_disable_audit_entry
(** @canonical Github_graphql.Private_repository_forking_disable_audit_entry.t *)

type private_repository_forking_enable_audit_entry
(** @canonical Github_graphql.Private_repository_forking_enable_audit_entry.t *)

type profile_item_showcase
(** @canonical Github_graphql.Profile_item_showcase.t *)

type profile_owner
(** @canonical Github_graphql.Profile_owner.t *)

type project
(** @canonical Github_graphql.Project.t *)

type project_card
(** @canonical Github_graphql.Project_card.t *)

type project_card_edge
(** @canonical Github_graphql.Project_card_edge.t *)

type project_card_item
(** @canonical Github_graphql.Project_card_item.t *)

type project_column
(** @canonical Github_graphql.Project_column.t *)

type project_column_edge
(** @canonical Github_graphql.Project_column_edge.t *)

type project_edge
(** @canonical Github_graphql.Project_edge.t *)

type project_owner
(** @canonical Github_graphql.Project_owner.t *)

type project_progress
(** @canonical Github_graphql.Project_progress.t *)

type project_v2
(** @canonical Github_graphql.Project_v2.t *)

type project_v2_actor
(** @canonical Github_graphql.Project_v2_actor.t *)

type project_v2_actor_edge
(** @canonical Github_graphql.Project_v2_actor_edge.t *)

type project_v2_edge
(** @canonical Github_graphql.Project_v2_edge.t *)

type project_v2_event
(** @canonical Github_graphql.Project_v2_event.t *)

type project_v2_field
(** @canonical Github_graphql.Project_v2_field.t *)

type project_v2_field_common
(** @canonical Github_graphql.Project_v2_field_common.t *)

type project_v2_field_configuration
(** @canonical Github_graphql.Project_v2_field_configuration.t *)

type project_v2_field_configuration_edge
(** @canonical Github_graphql.Project_v2_field_configuration_edge.t *)

type project_v2_field_edge
(** @canonical Github_graphql.Project_v2_field_edge.t *)

type project_v2_issue_field_values
(** @canonical Github_graphql.Project_v2_issue_field_values.t *)

type project_v2_item
(** @canonical Github_graphql.Project_v2_item.t *)

type project_v2_item_content
(** @canonical Github_graphql.Project_v2_item_content.t *)

type project_v2_item_edge
(** @canonical Github_graphql.Project_v2_item_edge.t *)

type project_v2_item_field_date_value
(** @canonical Github_graphql.Project_v2_item_field_date_value.t *)

type project_v2_item_field_iteration_value
(** @canonical Github_graphql.Project_v2_item_field_iteration_value.t *)

type project_v2_item_field_label_value
(** @canonical Github_graphql.Project_v2_item_field_label_value.t *)

type project_v2_item_field_milestone_value
(** @canonical Github_graphql.Project_v2_item_field_milestone_value.t *)

type project_v2_item_field_multi_select_value
(** @canonical Github_graphql.Project_v2_item_field_multi_select_value.t *)

type project_v2_item_field_number_value
(** @canonical Github_graphql.Project_v2_item_field_number_value.t *)

type project_v2_item_field_pull_request_value
(** @canonical Github_graphql.Project_v2_item_field_pull_request_value.t *)

type project_v2_item_field_repository_value
(** @canonical Github_graphql.Project_v2_item_field_repository_value.t *)

type project_v2_item_field_reviewer_value
(** @canonical Github_graphql.Project_v2_item_field_reviewer_value.t *)

type project_v2_item_field_single_select_value
(** @canonical Github_graphql.Project_v2_item_field_single_select_value.t *)

type project_v2_item_field_text_value
(** @canonical Github_graphql.Project_v2_item_field_text_value.t *)

type project_v2_item_field_user_value
(** @canonical Github_graphql.Project_v2_item_field_user_value.t *)

type project_v2_item_field_value
(** @canonical Github_graphql.Project_v2_item_field_value.t *)

type project_v2_item_field_value_common
(** @canonical Github_graphql.Project_v2_item_field_value_common.t *)

type project_v2_item_field_value_edge
(** @canonical Github_graphql.Project_v2_item_field_value_edge.t *)

type project_v2_item_issue_field_value
(** @canonical Github_graphql.Project_v2_item_issue_field_value.t *)

type project_v2_item_status_changed_event
(** @canonical Github_graphql.Project_v2_item_status_changed_event.t *)

type project_v2_iteration_field
(** @canonical Github_graphql.Project_v2_iteration_field.t *)

type project_v2_iteration_field_configuration
(** @canonical Github_graphql.Project_v2_iteration_field_configuration.t *)

type project_v2_iteration_field_iteration
(** @canonical Github_graphql.Project_v2_iteration_field_iteration.t *)

type project_v2_multi_select_field
(** @canonical Github_graphql.Project_v2_multi_select_field.t *)

type project_v2_multi_select_field_option
(** @canonical Github_graphql.Project_v2_multi_select_field_option.t *)

type project_v2_owner
(** @canonical Github_graphql.Project_v2_owner.t *)

type project_v2_recent
(** @canonical Github_graphql.Project_v2_recent.t *)

type project_v2_single_select_field
(** @canonical Github_graphql.Project_v2_single_select_field.t *)

type project_v2_single_select_field_option
(** @canonical Github_graphql.Project_v2_single_select_field_option.t *)

type project_v2_sort_by
(** @canonical Github_graphql.Project_v2_sort_by.t *)

type project_v2_sort_by_edge
(** @canonical Github_graphql.Project_v2_sort_by_edge.t *)

type project_v2_sort_by_field
(** @canonical Github_graphql.Project_v2_sort_by_field.t *)

type project_v2_sort_by_field_edge
(** @canonical Github_graphql.Project_v2_sort_by_field_edge.t *)

type project_v2_status_update
(** @canonical Github_graphql.Project_v2_status_update.t *)

type project_v2_status_update_edge
(** @canonical Github_graphql.Project_v2_status_update_edge.t *)

type project_v2_view
(** @canonical Github_graphql.Project_v2_view.t *)

type project_v2_view_configuration
(** @canonical Github_graphql.Project_v2_view_configuration.t *)

type project_v2_view_edge
(** @canonical Github_graphql.Project_v2_view_edge.t *)

type project_v2_workflow
(** @canonical Github_graphql.Project_v2_workflow.t *)

type project_v2_workflow_edge
(** @canonical Github_graphql.Project_v2_workflow_edge.t *)

type promote_repository_custom_property_payload
(** @canonical Github_graphql.Promote_repository_custom_property_payload.t *)

type property_target_definition
(** @canonical Github_graphql.Property_target_definition.t *)

type public_key
(** @canonical Github_graphql.Public_key.t *)

type public_key_edge
(** @canonical Github_graphql.Public_key_edge.t *)

type publish_sponsors_tier_payload
(** @canonical Github_graphql.Publish_sponsors_tier_payload.t *)

type pull_request
(** @canonical Github_graphql.Pull_request.t *)

type pull_request_changed_file
(** @canonical Github_graphql.Pull_request_changed_file.t *)

type pull_request_changed_file_edge
(** @canonical Github_graphql.Pull_request_changed_file_edge.t *)

type pull_request_commit
(** @canonical Github_graphql.Pull_request_commit.t *)

type pull_request_commit_comment_thread
(** @canonical Github_graphql.Pull_request_commit_comment_thread.t *)

type pull_request_commit_edge
(** @canonical Github_graphql.Pull_request_commit_edge.t *)

type pull_request_contributions_by_repository
(** @canonical Github_graphql.Pull_request_contributions_by_repository.t *)

type pull_request_creation_cap_config
(** @canonical Github_graphql.Pull_request_creation_cap_config.t *)

type pull_request_edge
(** @canonical Github_graphql.Pull_request_edge.t *)

type pull_request_parameters
(** @canonical Github_graphql.Pull_request_parameters.t *)

type pull_request_review
(** @canonical Github_graphql.Pull_request_review.t *)

type pull_request_review_comment
(** @canonical Github_graphql.Pull_request_review_comment.t *)

type pull_request_review_comment_edge
(** @canonical Github_graphql.Pull_request_review_comment_edge.t *)

type pull_request_review_contributions_by_repository
(** @canonical Github_graphql.Pull_request_review_contributions_by_repository.t *)

type pull_request_review_edge
(** @canonical Github_graphql.Pull_request_review_edge.t *)

type pull_request_review_thread
(** @canonical Github_graphql.Pull_request_review_thread.t *)

type pull_request_review_thread_edge
(** @canonical Github_graphql.Pull_request_review_thread_edge.t *)

type pull_request_revision_marker
(** @canonical Github_graphql.Pull_request_revision_marker.t *)

type pull_request_stack
(** @canonical Github_graphql.Pull_request_stack.t *)

type pull_request_stack_entry
(** @canonical Github_graphql.Pull_request_stack_entry.t *)

type pull_request_stack_entry_edge
(** @canonical Github_graphql.Pull_request_stack_entry_edge.t *)

type pull_request_template
(** @canonical Github_graphql.Pull_request_template.t *)

type pull_request_thread
(** @canonical Github_graphql.Pull_request_thread.t *)

type pull_request_timeline_item
(** @canonical Github_graphql.Pull_request_timeline_item.t *)

type pull_request_timeline_item_edge
(** @canonical Github_graphql.Pull_request_timeline_item_edge.t *)

type pull_request_timeline_items
(** @canonical Github_graphql.Pull_request_timeline_items.t *)

type pull_request_timeline_items_edge
(** @canonical Github_graphql.Pull_request_timeline_items_edge.t *)

type push
(** @canonical Github_graphql.Push.t *)

type push_allowance
(** @canonical Github_graphql.Push_allowance.t *)

type push_allowance_actor
(** @canonical Github_graphql.Push_allowance_actor.t *)

type push_allowance_edge
(** @canonical Github_graphql.Push_allowance_edge.t *)

type rate_limit
(** @canonical Github_graphql.Rate_limit.t *)

type reactable
(** @canonical Github_graphql.Reactable.t *)

type reacting_user_edge
(** @canonical Github_graphql.Reacting_user_edge.t *)

type reaction
(** @canonical Github_graphql.Reaction.t *)

type reaction_edge
(** @canonical Github_graphql.Reaction_edge.t *)

type reaction_group
(** @canonical Github_graphql.Reaction_group.t *)

type reactor
(** @canonical Github_graphql.Reactor.t *)

type reactor_edge
(** @canonical Github_graphql.Reactor_edge.t *)

type ready_for_review_event
(** @canonical Github_graphql.Ready_for_review_event.t *)

type ref_2
(** @canonical Github_graphql.Ref.t *)

type ref_edge
(** @canonical Github_graphql.Ref_edge.t *)

type ref_name_condition_target
(** @canonical Github_graphql.Ref_name_condition_target.t *)

type ref_update_rule
(** @canonical Github_graphql.Ref_update_rule.t *)

type referenced_event
(** @canonical Github_graphql.Referenced_event.t *)

type referenced_subject
(** @canonical Github_graphql.Referenced_subject.t *)

type regenerate_enterprise_identity_provider_recovery_codes_payload
(** @canonical Github_graphql.Regenerate_enterprise_identity_provider_recovery_codes_payload.t *)

type regenerate_verifiable_domain_token_payload
(** @canonical Github_graphql.Regenerate_verifiable_domain_token_payload.t *)

type reject_deployments_payload
(** @canonical Github_graphql.Reject_deployments_payload.t *)

type reject_pending_issue_suggestions_payload
(** @canonical Github_graphql.Reject_pending_issue_suggestions_payload.t *)

type release
(** @canonical Github_graphql.Release.t *)

type release_asset
(** @canonical Github_graphql.Release_asset.t *)

type release_asset_edge
(** @canonical Github_graphql.Release_asset_edge.t *)

type release_edge
(** @canonical Github_graphql.Release_edge.t *)

type remove_assignees_from_assignable_payload
(** @canonical Github_graphql.Remove_assignees_from_assignable_payload.t *)

type remove_blocked_by_payload
(** @canonical Github_graphql.Remove_blocked_by_payload.t *)

type remove_close_issue_references_payload
(** @canonical Github_graphql.Remove_close_issue_references_payload.t *)

type remove_enterprise_admin_payload
(** @canonical Github_graphql.Remove_enterprise_admin_payload.t *)

type remove_enterprise_identity_provider_payload
(** @canonical Github_graphql.Remove_enterprise_identity_provider_payload.t *)

type remove_enterprise_member_payload
(** @canonical Github_graphql.Remove_enterprise_member_payload.t *)

type remove_enterprise_organization_payload
(** @canonical Github_graphql.Remove_enterprise_organization_payload.t *)

type remove_enterprise_support_entitlement_payload
(** @canonical Github_graphql.Remove_enterprise_support_entitlement_payload.t *)

type remove_labels_from_labelable_payload
(** @canonical Github_graphql.Remove_labels_from_labelable_payload.t *)

type remove_outside_collaborator_payload
(** @canonical Github_graphql.Remove_outside_collaborator_payload.t *)

type remove_pull_request_creation_cap_bypass_users_payload
(** @canonical Github_graphql.Remove_pull_request_creation_cap_bypass_users_payload.t *)

type remove_reaction_payload
(** @canonical Github_graphql.Remove_reaction_payload.t *)

type remove_relates_to_payload
(** @canonical Github_graphql.Remove_relates_to_payload.t *)

type remove_star_payload
(** @canonical Github_graphql.Remove_star_payload.t *)

type remove_sub_issue_payload
(** @canonical Github_graphql.Remove_sub_issue_payload.t *)

type remove_upvote_payload
(** @canonical Github_graphql.Remove_upvote_payload.t *)

type removed_from_merge_queue_event
(** @canonical Github_graphql.Removed_from_merge_queue_event.t *)

type removed_from_project_event
(** @canonical Github_graphql.Removed_from_project_event.t *)

type removed_from_project_v2_event
(** @canonical Github_graphql.Removed_from_project_v2_event.t *)

type removed_from_stack_event
(** @canonical Github_graphql.Removed_from_stack_event.t *)

type renamed_title_event
(** @canonical Github_graphql.Renamed_title_event.t *)

type renamed_title_subject
(** @canonical Github_graphql.Renamed_title_subject.t *)

type reopen_discussion_payload
(** @canonical Github_graphql.Reopen_discussion_payload.t *)

type reopen_issue_payload
(** @canonical Github_graphql.Reopen_issue_payload.t *)

type reopen_pull_request_payload
(** @canonical Github_graphql.Reopen_pull_request_payload.t *)

type reopened_event
(** @canonical Github_graphql.Reopened_event.t *)

type reorder_environment_payload
(** @canonical Github_graphql.Reorder_environment_payload.t *)

type replace_actors_for_assignable_payload
(** @canonical Github_graphql.Replace_actors_for_assignable_payload.t *)

type repo_access_audit_entry
(** @canonical Github_graphql.Repo_access_audit_entry.t *)

type repo_add_member_audit_entry
(** @canonical Github_graphql.Repo_add_member_audit_entry.t *)

type repo_add_topic_audit_entry
(** @canonical Github_graphql.Repo_add_topic_audit_entry.t *)

type repo_archived_audit_entry
(** @canonical Github_graphql.Repo_archived_audit_entry.t *)

type repo_change_merge_setting_audit_entry
(** @canonical Github_graphql.Repo_change_merge_setting_audit_entry.t *)

type repo_config_disable_anonymous_git_access_audit_entry
(** @canonical Github_graphql.Repo_config_disable_anonymous_git_access_audit_entry.t *)

type repo_config_disable_collaborators_only_audit_entry
(** @canonical Github_graphql.Repo_config_disable_collaborators_only_audit_entry.t *)

type repo_config_disable_contributors_only_audit_entry
(** @canonical Github_graphql.Repo_config_disable_contributors_only_audit_entry.t *)

type repo_config_disable_sockpuppet_disallowed_audit_entry
(** @canonical Github_graphql.Repo_config_disable_sockpuppet_disallowed_audit_entry.t *)

type repo_config_enable_anonymous_git_access_audit_entry
(** @canonical Github_graphql.Repo_config_enable_anonymous_git_access_audit_entry.t *)

type repo_config_enable_collaborators_only_audit_entry
(** @canonical Github_graphql.Repo_config_enable_collaborators_only_audit_entry.t *)

type repo_config_enable_contributors_only_audit_entry
(** @canonical Github_graphql.Repo_config_enable_contributors_only_audit_entry.t *)

type repo_config_enable_sockpuppet_disallowed_audit_entry
(** @canonical Github_graphql.Repo_config_enable_sockpuppet_disallowed_audit_entry.t *)

type repo_config_lock_anonymous_git_access_audit_entry
(** @canonical Github_graphql.Repo_config_lock_anonymous_git_access_audit_entry.t *)

type repo_config_unlock_anonymous_git_access_audit_entry
(** @canonical Github_graphql.Repo_config_unlock_anonymous_git_access_audit_entry.t *)

type repo_create_audit_entry
(** @canonical Github_graphql.Repo_create_audit_entry.t *)

type repo_destroy_audit_entry
(** @canonical Github_graphql.Repo_destroy_audit_entry.t *)

type repo_remove_member_audit_entry
(** @canonical Github_graphql.Repo_remove_member_audit_entry.t *)

type repo_remove_topic_audit_entry
(** @canonical Github_graphql.Repo_remove_topic_audit_entry.t *)

type repository
(** @canonical Github_graphql.Repository.t *)

type repository_audit_entry_data
(** @canonical Github_graphql.Repository_audit_entry_data.t *)

type repository_codeowners
(** @canonical Github_graphql.Repository_codeowners.t *)

type repository_codeowners_error
(** @canonical Github_graphql.Repository_codeowners_error.t *)

type repository_collaborator_edge
(** @canonical Github_graphql.Repository_collaborator_edge.t *)

type repository_contact_link
(** @canonical Github_graphql.Repository_contact_link.t *)

type repository_copilot_code_review_effort
(** @canonical Github_graphql.Repository_copilot_code_review_effort.t *)

type repository_copilot_code_review_settings
(** @canonical Github_graphql.Repository_copilot_code_review_settings.t *)

type repository_custom_property
(** @canonical Github_graphql.Repository_custom_property.t *)

type repository_custom_property_edge
(** @canonical Github_graphql.Repository_custom_property_edge.t *)

type repository_custom_property_value
(** @canonical Github_graphql.Repository_custom_property_value.t *)

type repository_custom_property_value_edge
(** @canonical Github_graphql.Repository_custom_property_value_edge.t *)

type repository_discussion_author
(** @canonical Github_graphql.Repository_discussion_author.t *)

type repository_discussion_comment_author
(** @canonical Github_graphql.Repository_discussion_comment_author.t *)

type repository_edge
(** @canonical Github_graphql.Repository_edge.t *)

type repository_id_condition_target
(** @canonical Github_graphql.Repository_id_condition_target.t *)

type repository_info
(** @canonical Github_graphql.Repository_info.t *)

type repository_interaction_ability
(** @canonical Github_graphql.Repository_interaction_ability.t *)

type repository_invitation
(** @canonical Github_graphql.Repository_invitation.t *)

type repository_invitation_edge
(** @canonical Github_graphql.Repository_invitation_edge.t *)

type repository_migration
(** @canonical Github_graphql.Repository_migration.t *)

type repository_migration_edge
(** @canonical Github_graphql.Repository_migration_edge.t *)

type repository_name_condition_target
(** @canonical Github_graphql.Repository_name_condition_target.t *)

type repository_node
(** @canonical Github_graphql.Repository_node.t *)

type repository_owner
(** @canonical Github_graphql.Repository_owner.t *)

type repository_plan_features
(** @canonical Github_graphql.Repository_plan_features.t *)

type repository_property_condition_target
(** @canonical Github_graphql.Repository_property_condition_target.t *)

type repository_rule
(** @canonical Github_graphql.Repository_rule.t *)

type repository_rule_conditions
(** @canonical Github_graphql.Repository_rule_conditions.t *)

type repository_rule_edge
(** @canonical Github_graphql.Repository_rule_edge.t *)

type repository_ruleset
(** @canonical Github_graphql.Repository_ruleset.t *)

type repository_ruleset_bypass_actor
(** @canonical Github_graphql.Repository_ruleset_bypass_actor.t *)

type repository_ruleset_bypass_actor_edge
(** @canonical Github_graphql.Repository_ruleset_bypass_actor_edge.t *)

type repository_ruleset_edge
(** @canonical Github_graphql.Repository_ruleset_edge.t *)

type repository_topic
(** @canonical Github_graphql.Repository_topic.t *)

type repository_topic_edge
(** @canonical Github_graphql.Repository_topic_edge.t *)

type repository_visibility_change_disable_audit_entry
(** @canonical Github_graphql.Repository_visibility_change_disable_audit_entry.t *)

type repository_visibility_change_enable_audit_entry
(** @canonical Github_graphql.Repository_visibility_change_enable_audit_entry.t *)

type repository_vulnerability_alert
(** @canonical Github_graphql.Repository_vulnerability_alert.t *)

type repository_vulnerability_alert_edge
(** @canonical Github_graphql.Repository_vulnerability_alert_edge.t *)

type reprioritize_sub_issue_payload
(** @canonical Github_graphql.Reprioritize_sub_issue_payload.t *)

type request_copilot_code_review_payload
(** @canonical Github_graphql.Request_copilot_code_review_payload.t *)

type request_reviews_by_login_payload
(** @canonical Github_graphql.Request_reviews_by_login_payload.t *)

type request_reviews_payload
(** @canonical Github_graphql.Request_reviews_payload.t *)

type requested_reviewer
(** @canonical Github_graphql.Requested_reviewer.t *)

type requested_reviewer_edge
(** @canonical Github_graphql.Requested_reviewer_edge.t *)

type requirable_by_pull_request
(** @canonical Github_graphql.Requirable_by_pull_request.t *)

type required_deployments_parameters
(** @canonical Github_graphql.Required_deployments_parameters.t *)

type required_reviewer_configuration
(** @canonical Github_graphql.Required_reviewer_configuration.t *)

type required_status_check_description
(** @canonical Github_graphql.Required_status_check_description.t *)

type required_status_checks_parameters
(** @canonical Github_graphql.Required_status_checks_parameters.t *)

type rerequest_check_suite_payload
(** @canonical Github_graphql.Rerequest_check_suite_payload.t *)

type rerequest_reviews_payload
(** @canonical Github_graphql.Rerequest_reviews_payload.t *)

type resolve_review_thread_payload
(** @canonical Github_graphql.Resolve_review_thread_payload.t *)

type restricted_contribution
(** @canonical Github_graphql.Restricted_contribution.t *)

type retire_sponsors_tier_payload
(** @canonical Github_graphql.Retire_sponsors_tier_payload.t *)

type revert_pull_request_payload
(** @canonical Github_graphql.Revert_pull_request_payload.t *)

type review_dismissal_allowance
(** @canonical Github_graphql.Review_dismissal_allowance.t *)

type review_dismissal_allowance_actor
(** @canonical Github_graphql.Review_dismissal_allowance_actor.t *)

type review_dismissal_allowance_edge
(** @canonical Github_graphql.Review_dismissal_allowance_edge.t *)

type review_dismissed_event
(** @canonical Github_graphql.Review_dismissed_event.t *)

type review_request
(** @canonical Github_graphql.Review_request.t *)

type review_request_edge
(** @canonical Github_graphql.Review_request_edge.t *)

type review_request_removed_event
(** @canonical Github_graphql.Review_request_removed_event.t *)

type review_requested_event
(** @canonical Github_graphql.Review_requested_event.t *)

type review_status_hovercard_context
(** @canonical Github_graphql.Review_status_hovercard_context.t *)

type revoke_enterprise_organizations_migrator_role_payload
(** @canonical Github_graphql.Revoke_enterprise_organizations_migrator_role_payload.t *)

type revoke_migrator_role_payload
(** @canonical Github_graphql.Revoke_migrator_role_payload.t *)

type rule_parameters
(** @canonical Github_graphql.Rule_parameters.t *)

type rule_source
(** @canonical Github_graphql.Rule_source.t *)

type saved_reply
(** @canonical Github_graphql.Saved_reply.t *)

type saved_reply_edge
(** @canonical Github_graphql.Saved_reply_edge.t *)

type search_result_item
(** @canonical Github_graphql.Search_result_item.t *)

type search_result_item_edge
(** @canonical Github_graphql.Search_result_item_edge.t *)

type security_advisory
(** @canonical Github_graphql.Security_advisory.t *)

type security_advisory_edge
(** @canonical Github_graphql.Security_advisory_edge.t *)

type security_advisory_identifier
(** @canonical Github_graphql.Security_advisory_identifier.t *)

type security_advisory_package
(** @canonical Github_graphql.Security_advisory_package.t *)

type security_advisory_package_version
(** @canonical Github_graphql.Security_advisory_package_version.t *)

type security_advisory_reference
(** @canonical Github_graphql.Security_advisory_reference.t *)

type security_vulnerability
(** @canonical Github_graphql.Security_vulnerability.t *)

type security_vulnerability_edge
(** @canonical Github_graphql.Security_vulnerability_edge.t *)

type set_enterprise_identity_provider_payload
(** @canonical Github_graphql.Set_enterprise_identity_provider_payload.t *)

type set_issue_field_value_payload
(** @canonical Github_graphql.Set_issue_field_value_payload.t *)

type set_issue_status_payload
(** @canonical Github_graphql.Set_issue_status_payload.t *)

type set_organization_interaction_limit_payload
(** @canonical Github_graphql.Set_organization_interaction_limit_payload.t *)

type set_repository_custom_property_values_payload
(** @canonical Github_graphql.Set_repository_custom_property_values_payload.t *)

type set_repository_interaction_limit_payload
(** @canonical Github_graphql.Set_repository_interaction_limit_payload.t *)

type set_user_interaction_limit_payload
(** @canonical Github_graphql.Set_user_interaction_limit_payload.t *)

type smime_signature
(** @canonical Github_graphql.Smime_signature.t *)

type social_account
(** @canonical Github_graphql.Social_account.t *)

type social_account_edge
(** @canonical Github_graphql.Social_account_edge.t *)

type sponsor
(** @canonical Github_graphql.Sponsor.t *)

type sponsor_and_lifetime_value
(** @canonical Github_graphql.Sponsor_and_lifetime_value.t *)

type sponsor_and_lifetime_value_edge
(** @canonical Github_graphql.Sponsor_and_lifetime_value_edge.t *)

type sponsor_edge
(** @canonical Github_graphql.Sponsor_edge.t *)

type sponsorable
(** @canonical Github_graphql.Sponsorable.t *)

type sponsorable_item
(** @canonical Github_graphql.Sponsorable_item.t *)

type sponsorable_item_edge
(** @canonical Github_graphql.Sponsorable_item_edge.t *)

type sponsors_activity
(** @canonical Github_graphql.Sponsors_activity.t *)

type sponsors_activity_edge
(** @canonical Github_graphql.Sponsors_activity_edge.t *)

type sponsors_goal
(** @canonical Github_graphql.Sponsors_goal.t *)

type sponsors_listing
(** @canonical Github_graphql.Sponsors_listing.t *)

type sponsors_listing_featureable_item
(** @canonical Github_graphql.Sponsors_listing_featureable_item.t *)

type sponsors_listing_featured_item
(** @canonical Github_graphql.Sponsors_listing_featured_item.t *)

type sponsors_tier
(** @canonical Github_graphql.Sponsors_tier.t *)

type sponsors_tier_admin_info
(** @canonical Github_graphql.Sponsors_tier_admin_info.t *)

type sponsors_tier_edge
(** @canonical Github_graphql.Sponsors_tier_edge.t *)

type sponsorship
(** @canonical Github_graphql.Sponsorship.t *)

type sponsorship_edge
(** @canonical Github_graphql.Sponsorship_edge.t *)

type sponsorship_newsletter
(** @canonical Github_graphql.Sponsorship_newsletter.t *)

type sponsorship_newsletter_edge
(** @canonical Github_graphql.Sponsorship_newsletter_edge.t *)

type ssh_signature
(** @canonical Github_graphql.Ssh_signature.t *)

type stargazer_edge
(** @canonical Github_graphql.Stargazer_edge.t *)

type starrable
(** @canonical Github_graphql.Starrable.t *)

type starred_repository_edge
(** @canonical Github_graphql.Starred_repository_edge.t *)

type start_organization_migration_payload
(** @canonical Github_graphql.Start_organization_migration_payload.t *)

type start_repository_migration_payload
(** @canonical Github_graphql.Start_repository_migration_payload.t *)

type status
(** @canonical Github_graphql.Status.t *)

type status_check_configuration
(** @canonical Github_graphql.Status_check_configuration.t *)

type status_check_rollup
(** @canonical Github_graphql.Status_check_rollup.t *)

type status_check_rollup_context
(** @canonical Github_graphql.Status_check_rollup_context.t *)

type status_check_rollup_context_edge
(** @canonical Github_graphql.Status_check_rollup_context_edge.t *)

type status_context
(** @canonical Github_graphql.Status_context.t *)

type status_context_state_count
(** @canonical Github_graphql.Status_context_state_count.t *)

type stripe_connect_account
(** @canonical Github_graphql.Stripe_connect_account.t *)

type sub_issue_added_event
(** @canonical Github_graphql.Sub_issue_added_event.t *)

type sub_issue_removed_event
(** @canonical Github_graphql.Sub_issue_removed_event.t *)

type sub_issues_summary
(** @canonical Github_graphql.Sub_issues_summary.t *)

type submit_pull_request_review_payload
(** @canonical Github_graphql.Submit_pull_request_review_payload.t *)

type submodule
(** @canonical Github_graphql.Submodule.t *)

type submodule_edge
(** @canonical Github_graphql.Submodule_edge.t *)

type subscribable
(** @canonical Github_graphql.Subscribable.t *)

type subscribable_thread
(** @canonical Github_graphql.Subscribable_thread.t *)

type subscribed_event
(** @canonical Github_graphql.Subscribed_event.t *)

type suggested_reviewer
(** @canonical Github_graphql.Suggested_reviewer.t *)

type suggested_reviewer_actor
(** @canonical Github_graphql.Suggested_reviewer_actor.t *)

type suggested_reviewer_actor_edge
(** @canonical Github_graphql.Suggested_reviewer_actor_edge.t *)

type tag
(** @canonical Github_graphql.Tag.t *)

type tag_name_pattern_parameters
(** @canonical Github_graphql.Tag_name_pattern_parameters.t *)

type team
(** @canonical Github_graphql.Team.t *)

type team_add_member_audit_entry
(** @canonical Github_graphql.Team_add_member_audit_entry.t *)

type team_add_repository_audit_entry
(** @canonical Github_graphql.Team_add_repository_audit_entry.t *)

type team_audit_entry_data
(** @canonical Github_graphql.Team_audit_entry_data.t *)

type team_change_parent_team_audit_entry
(** @canonical Github_graphql.Team_change_parent_team_audit_entry.t *)

type team_edge
(** @canonical Github_graphql.Team_edge.t *)

type team_member_edge
(** @canonical Github_graphql.Team_member_edge.t *)

type team_remove_member_audit_entry
(** @canonical Github_graphql.Team_remove_member_audit_entry.t *)

type team_remove_repository_audit_entry
(** @canonical Github_graphql.Team_remove_repository_audit_entry.t *)

type team_repository_edge
(** @canonical Github_graphql.Team_repository_edge.t *)

type team_review_requestable
(** @canonical Github_graphql.Team_review_requestable.t *)

type text_match
(** @canonical Github_graphql.Text_match.t *)

type text_match_highlight
(** @canonical Github_graphql.Text_match_highlight.t *)

type topic
(** @canonical Github_graphql.Topic.t *)

type topic_audit_entry_data
(** @canonical Github_graphql.Topic_audit_entry_data.t *)

type transfer_enterprise_organization_payload
(** @canonical Github_graphql.Transfer_enterprise_organization_payload.t *)

type transfer_issue_payload
(** @canonical Github_graphql.Transfer_issue_payload.t *)

type transferred_event
(** @canonical Github_graphql.Transferred_event.t *)

type tree
(** @canonical Github_graphql.Tree.t *)

type tree_entry
(** @canonical Github_graphql.Tree_entry.t *)

type unarchive_project_v2_item_payload
(** @canonical Github_graphql.Unarchive_project_v2_item_payload.t *)

type unarchive_pull_request_payload
(** @canonical Github_graphql.Unarchive_pull_request_payload.t *)

type unarchive_repository_payload
(** @canonical Github_graphql.Unarchive_repository_payload.t *)

type unassigned_event
(** @canonical Github_graphql.Unassigned_event.t *)

type unfollow_organization_payload
(** @canonical Github_graphql.Unfollow_organization_payload.t *)

type unfollow_user_payload
(** @canonical Github_graphql.Unfollow_user_payload.t *)

type uniform_resource_locatable
(** @canonical Github_graphql.Uniform_resource_locatable.t *)

type unknown_signature
(** @canonical Github_graphql.Unknown_signature.t *)

type unlabeled_event
(** @canonical Github_graphql.Unlabeled_event.t *)

type unlink_project_v2_from_repository_payload
(** @canonical Github_graphql.Unlink_project_v2_from_repository_payload.t *)

type unlink_project_v2_from_team_payload
(** @canonical Github_graphql.Unlink_project_v2_from_team_payload.t *)

type unlink_repository_from_project_payload
(** @canonical Github_graphql.Unlink_repository_from_project_payload.t *)

type unlock_lockable_payload
(** @canonical Github_graphql.Unlock_lockable_payload.t *)

type unlocked_event
(** @canonical Github_graphql.Unlocked_event.t *)

type unmark_discussion_comment_as_answer_payload
(** @canonical Github_graphql.Unmark_discussion_comment_as_answer_payload.t *)

type unmark_file_as_viewed_payload
(** @canonical Github_graphql.Unmark_file_as_viewed_payload.t *)

type unmark_issue_as_duplicate_payload
(** @canonical Github_graphql.Unmark_issue_as_duplicate_payload.t *)

type unmark_project_v2_as_template_payload
(** @canonical Github_graphql.Unmark_project_v2_as_template_payload.t *)

type unmarked_as_duplicate_event
(** @canonical Github_graphql.Unmarked_as_duplicate_event.t *)

type unminimize_comment_payload
(** @canonical Github_graphql.Unminimize_comment_payload.t *)

type unpin_issue_comment_payload
(** @canonical Github_graphql.Unpin_issue_comment_payload.t *)

type unpin_issue_payload
(** @canonical Github_graphql.Unpin_issue_payload.t *)

type unpinned_event
(** @canonical Github_graphql.Unpinned_event.t *)

type unresolve_review_thread_payload
(** @canonical Github_graphql.Unresolve_review_thread_payload.t *)

type unsubscribed_event
(** @canonical Github_graphql.Unsubscribed_event.t *)

type updatable
(** @canonical Github_graphql.Updatable.t *)

type updatable_comment
(** @canonical Github_graphql.Updatable_comment.t *)

type update_branch_protection_rule_payload
(** @canonical Github_graphql.Update_branch_protection_rule_payload.t *)

type update_check_run_payload
(** @canonical Github_graphql.Update_check_run_payload.t *)

type update_check_suite_preferences_payload
(** @canonical Github_graphql.Update_check_suite_preferences_payload.t *)

type update_discussion_comment_payload
(** @canonical Github_graphql.Update_discussion_comment_payload.t *)

type update_discussion_payload
(** @canonical Github_graphql.Update_discussion_payload.t *)

type update_enterprise_administrator_role_payload
(** @canonical Github_graphql.Update_enterprise_administrator_role_payload.t *)

type update_enterprise_allow_private_repository_forking_setting_payload
(** @canonical Github_graphql.Update_enterprise_allow_private_repository_forking_setting_payload.t *)

type update_enterprise_copilot_code_review_policy_payload
(** @canonical Github_graphql.Update_enterprise_copilot_code_review_policy_payload.t *)

type update_enterprise_default_repository_permission_setting_payload
(** @canonical Github_graphql.Update_enterprise_default_repository_permission_setting_payload.t *)

type update_enterprise_deploy_key_setting_payload
(** @canonical Github_graphql.Update_enterprise_deploy_key_setting_payload.t *)

type update_enterprise_members_can_change_repository_visibility_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_change_repository_visibility_setting_payload.t *)

type update_enterprise_members_can_create_repositories_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_create_repositories_setting_payload.t *)

type update_enterprise_members_can_delete_issues_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_delete_issues_setting_payload.t *)

type update_enterprise_members_can_delete_repositories_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_delete_repositories_setting_payload.t *)

type update_enterprise_members_can_invite_collaborators_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_invite_collaborators_setting_payload.t *)

type update_enterprise_members_can_make_purchases_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_make_purchases_setting_payload.t *)

type update_enterprise_members_can_update_protected_branches_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_update_protected_branches_setting_payload.t *)

type update_enterprise_members_can_view_dependency_insights_setting_payload
(** @canonical Github_graphql.Update_enterprise_members_can_view_dependency_insights_setting_payload.t *)

type update_enterprise_organization_projects_setting_payload
(** @canonical Github_graphql.Update_enterprise_organization_projects_setting_payload.t *)

type update_enterprise_owner_organization_role_payload
(** @canonical Github_graphql.Update_enterprise_owner_organization_role_payload.t *)

type update_enterprise_profile_payload
(** @canonical Github_graphql.Update_enterprise_profile_payload.t *)

type update_enterprise_repository_projects_setting_payload
(** @canonical Github_graphql.Update_enterprise_repository_projects_setting_payload.t *)

type update_enterprise_two_factor_authentication_disallowed_methods_setting_payload
(** @canonical Github_graphql.Update_enterprise_two_factor_authentication_disallowed_methods_setting_payload.t *)

type update_enterprise_two_factor_authentication_required_setting_payload
(** @canonical Github_graphql.Update_enterprise_two_factor_authentication_required_setting_payload.t *)

type update_environment_payload
(** @canonical Github_graphql.Update_environment_payload.t *)

type update_ip_allow_list_enabled_setting_payload
(** @canonical Github_graphql.Update_ip_allow_list_enabled_setting_payload.t *)

type update_ip_allow_list_entry_payload
(** @canonical Github_graphql.Update_ip_allow_list_entry_payload.t *)

type update_ip_allow_list_for_installed_apps_enabled_setting_payload
(** @canonical Github_graphql.Update_ip_allow_list_for_installed_apps_enabled_setting_payload.t *)

type update_ip_allow_list_user_level_enforcement_enabled_setting_payload
(** @canonical Github_graphql.Update_ip_allow_list_user_level_enforcement_enabled_setting_payload.t *)

type update_issue_comment_payload
(** @canonical Github_graphql.Update_issue_comment_payload.t *)

type update_issue_field_payload
(** @canonical Github_graphql.Update_issue_field_payload.t *)

type update_issue_field_value_payload
(** @canonical Github_graphql.Update_issue_field_value_payload.t *)

type update_issue_issue_type_payload
(** @canonical Github_graphql.Update_issue_issue_type_payload.t *)

type update_issue_payload
(** @canonical Github_graphql.Update_issue_payload.t *)

type update_issue_type_payload
(** @canonical Github_graphql.Update_issue_type_payload.t *)

type update_label_payload
(** @canonical Github_graphql.Update_label_payload.t *)

type update_notification_restriction_setting_payload
(** @canonical Github_graphql.Update_notification_restriction_setting_payload.t *)

type update_organization_allow_private_repository_forking_setting_payload
(** @canonical Github_graphql.Update_organization_allow_private_repository_forking_setting_payload.t *)

type update_organization_copilot_code_review_policy_payload
(** @canonical Github_graphql.Update_organization_copilot_code_review_policy_payload.t *)

type update_organization_copilot_code_review_runner_configuration_payload
(** @canonical Github_graphql.Update_organization_copilot_code_review_runner_configuration_payload.t *)

type update_organization_copilot_code_review_settings_payload
(** @canonical Github_graphql.Update_organization_copilot_code_review_settings_payload.t *)

type update_organization_web_commit_signoff_setting_payload
(** @canonical Github_graphql.Update_organization_web_commit_signoff_setting_payload.t *)

type update_parameters
(** @canonical Github_graphql.Update_parameters.t *)

type update_patreon_sponsorability_payload
(** @canonical Github_graphql.Update_patreon_sponsorability_payload.t *)

type update_project_card_payload
(** @canonical Github_graphql.Update_project_card_payload.t *)

type update_project_column_payload
(** @canonical Github_graphql.Update_project_column_payload.t *)

type update_project_payload
(** @canonical Github_graphql.Update_project_payload.t *)

type update_project_v2_collaborators_payload
(** @canonical Github_graphql.Update_project_v2_collaborators_payload.t *)

type update_project_v2_draft_issue_payload
(** @canonical Github_graphql.Update_project_v2_draft_issue_payload.t *)

type update_project_v2_field_payload
(** @canonical Github_graphql.Update_project_v2_field_payload.t *)

type update_project_v2_item_field_value_payload
(** @canonical Github_graphql.Update_project_v2_item_field_value_payload.t *)

type update_project_v2_item_position_payload
(** @canonical Github_graphql.Update_project_v2_item_position_payload.t *)

type update_project_v2_payload
(** @canonical Github_graphql.Update_project_v2_payload.t *)

type update_project_v2_status_update_payload
(** @canonical Github_graphql.Update_project_v2_status_update_payload.t *)

type update_project_v2_view_payload
(** @canonical Github_graphql.Update_project_v2_view_payload.t *)

type update_pull_request_branch_payload
(** @canonical Github_graphql.Update_pull_request_branch_payload.t *)

type update_pull_request_payload
(** @canonical Github_graphql.Update_pull_request_payload.t *)

type update_pull_request_review_comment_payload
(** @canonical Github_graphql.Update_pull_request_review_comment_payload.t *)

type update_pull_request_review_payload
(** @canonical Github_graphql.Update_pull_request_review_payload.t *)

type update_ref_payload
(** @canonical Github_graphql.Update_ref_payload.t *)

type update_refs_payload
(** @canonical Github_graphql.Update_refs_payload.t *)

type update_repository_copilot_code_review_settings_payload
(** @canonical Github_graphql.Update_repository_copilot_code_review_settings_payload.t *)

type update_repository_custom_property_payload
(** @canonical Github_graphql.Update_repository_custom_property_payload.t *)

type update_repository_payload
(** @canonical Github_graphql.Update_repository_payload.t *)

type update_repository_ruleset_payload
(** @canonical Github_graphql.Update_repository_ruleset_payload.t *)

type update_repository_web_commit_signoff_setting_payload
(** @canonical Github_graphql.Update_repository_web_commit_signoff_setting_payload.t *)

type update_sponsorship_preferences_payload
(** @canonical Github_graphql.Update_sponsorship_preferences_payload.t *)

type update_subscription_payload
(** @canonical Github_graphql.Update_subscription_payload.t *)

type update_team_review_assignment_payload
(** @canonical Github_graphql.Update_team_review_assignment_payload.t *)

type update_teams_repository_payload
(** @canonical Github_graphql.Update_teams_repository_payload.t *)

type update_topics_payload
(** @canonical Github_graphql.Update_topics_payload.t *)

type update_user_list_payload
(** @canonical Github_graphql.Update_user_list_payload.t *)

type update_user_lists_for_item_payload
(** @canonical Github_graphql.Update_user_lists_for_item_payload.t *)

type user
(** @canonical Github_graphql.User.t *)

type user_blocked_event
(** @canonical Github_graphql.User_blocked_event.t *)

type user_content_edit
(** @canonical Github_graphql.User_content_edit.t *)

type user_content_edit_edge
(** @canonical Github_graphql.User_content_edit_edge.t *)

type user_edge
(** @canonical Github_graphql.User_edge.t *)

type user_email_metadata
(** @canonical Github_graphql.User_email_metadata.t *)

type user_list
(** @canonical Github_graphql.User_list.t *)

type user_list_edge
(** @canonical Github_graphql.User_list_edge.t *)

type user_list_items
(** @canonical Github_graphql.User_list_items.t *)

type user_list_items_edge
(** @canonical Github_graphql.User_list_items_edge.t *)

type user_list_suggestion
(** @canonical Github_graphql.User_list_suggestion.t *)

type user_namespace_repository
(** @canonical Github_graphql.User_namespace_repository.t *)

type user_namespace_repository_edge
(** @canonical Github_graphql.User_namespace_repository_edge.t *)

type user_status
(** @canonical Github_graphql.User_status.t *)

type user_status_edge
(** @canonical Github_graphql.User_status_edge.t *)

type verifiable_domain
(** @canonical Github_graphql.Verifiable_domain.t *)

type verifiable_domain_edge
(** @canonical Github_graphql.Verifiable_domain_edge.t *)

type verifiable_domain_owner
(** @canonical Github_graphql.Verifiable_domain_owner.t *)

type verify_verifiable_domain_payload
(** @canonical Github_graphql.Verify_verifiable_domain_payload.t *)

type viewer_hovercard_context
(** @canonical Github_graphql.Viewer_hovercard_context.t *)

type votable
(** @canonical Github_graphql.Votable.t *)

type workflow
(** @canonical Github_graphql.Workflow.t *)

type workflow_file_reference
(** @canonical Github_graphql.Workflow_file_reference.t *)

type workflow_run
(** @canonical Github_graphql.Workflow_run.t *)

type workflow_run_edge
(** @canonical Github_graphql.Workflow_run_edge.t *)

type workflow_run_file
(** @canonical Github_graphql.Workflow_run_file.t *)

type workflows_parameters
(** @canonical Github_graphql.Workflows_parameters.t *)

type entity
(** @canonical Github_graphql.Entity.t *)

(* Connections. *)

type actor_connection = (actor, [ `ActorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Actor_connection.t *)

type assignee_connection =
  (assignee, [ `AssigneeConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Assignee_connection.t *)

type branch_protection_rule_conflict_connection =
  ( branch_protection_rule_conflict,
    [ `BranchProtectionRuleConflictConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Branch_protection_rule_conflict_connection.t *)

type branch_protection_rule_connection =
  ( branch_protection_rule,
    [ `BranchProtectionRuleConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Branch_protection_rule_connection.t *)

type bypass_force_push_allowance_connection =
  ( bypass_force_push_allowance,
    [ `BypassForcePushAllowanceConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Bypass_force_push_allowance_connection.t *)

type bypass_pull_request_allowance_connection =
  ( bypass_pull_request_allowance,
    [ `BypassPullRequestAllowanceConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Bypass_pull_request_allowance_connection.t *)

type cwe_connection = (cwe, [ `CWEConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Cwe_connection.t *)

type check_annotation_connection =
  (check_annotation, [ `CheckAnnotationConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Check_annotation_connection.t *)

type check_run_connection =
  (check_run, [ `CheckRunConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Check_run_connection.t *)

type check_step_connection =
  (check_step, [ `CheckStepConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Check_step_connection.t *)

type check_suite_connection =
  (check_suite, [ `CheckSuiteConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Check_suite_connection.t *)

type commit_comment_connection =
  (commit_comment, [ `CommitCommentConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Commit_comment_connection.t *)

type commit_connection =
  (commit, [ `CommitConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Commit_connection.t *)

type commit_history_connection =
  (commit, [ `CommitHistoryConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Commit_history_connection.t *)

type comparison_commit_connection =
  (commit, [ `ComparisonCommitConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Comparison_commit_connection.t *)

type created_commit_contribution_connection =
  ( created_commit_contribution,
    [ `CreatedCommitContributionConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Created_commit_contribution_connection.t *)

type created_issue_contribution_connection =
  ( created_issue_contribution,
    [ `CreatedIssueContributionConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Created_issue_contribution_connection.t *)

type created_pull_request_contribution_connection =
  ( created_pull_request_contribution,
    [ `CreatedPullRequestContributionConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Created_pull_request_contribution_connection.t *)

type created_pull_request_review_contribution_connection =
  ( created_pull_request_review_contribution,
    [ `CreatedPullRequestReviewContributionConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Created_pull_request_review_contribution_connection.t *)

type created_repository_contribution_connection =
  ( created_repository_contribution,
    [ `CreatedRepositoryContributionConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Created_repository_contribution_connection.t *)

type dependency_graph_dependency_connection =
  ( dependency_graph_dependency,
    [ `DependencyGraphDependencyConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Dependency_graph_dependency_connection.t *)

type dependency_graph_manifest_connection =
  ( dependency_graph_manifest,
    [ `DependencyGraphManifestConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Dependency_graph_manifest_connection.t *)

type deploy_key_connection =
  (deploy_key, [ `DeployKeyConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Deploy_key_connection.t *)

type deployment_connection =
  (deployment, [ `DeploymentConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Deployment_connection.t *)

type deployment_protection_rule_connection =
  ( deployment_protection_rule,
    [ `DeploymentProtectionRuleConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Deployment_protection_rule_connection.t *)

type deployment_request_connection =
  ( deployment_request,
    [ `DeploymentRequestConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Deployment_request_connection.t *)

type deployment_review_connection =
  (deployment_review, [ `DeploymentReviewConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Deployment_review_connection.t *)

type deployment_reviewer_connection =
  ( deployment_reviewer,
    [ `DeploymentReviewerConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Deployment_reviewer_connection.t *)

type deployment_status_connection =
  (deployment_status, [ `DeploymentStatusConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Deployment_status_connection.t *)

type discussion_category_connection =
  ( discussion_category,
    [ `DiscussionCategoryConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Discussion_category_connection.t *)

type discussion_comment_connection =
  ( discussion_comment,
    [ `DiscussionCommentConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Discussion_comment_connection.t *)

type discussion_connection =
  (discussion, [ `DiscussionConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Discussion_connection.t *)

type discussion_poll_option_connection =
  ( discussion_poll_option,
    [ `DiscussionPollOptionConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Discussion_poll_option_connection.t *)

type enterprise_administrator_connection =
  (user, [ `EnterpriseAdministratorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Enterprise_administrator_connection.t *)

type enterprise_administrator_invitation_connection =
  ( enterprise_administrator_invitation,
    [ `EnterpriseAdministratorInvitationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_administrator_invitation_connection.t *)

type enterprise_connection =
  (enterprise, [ `EnterpriseConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Enterprise_connection.t *)

type enterprise_failed_invitation_connection =
  ( organization_invitation,
    [ `EnterpriseFailedInvitationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_failed_invitation_connection.t *)

type enterprise_member_connection =
  (enterprise_member, [ `EnterpriseMemberConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Enterprise_member_connection.t *)

type enterprise_member_invitation_connection =
  ( enterprise_member_invitation,
    [ `EnterpriseMemberInvitationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_member_invitation_connection.t *)

type enterprise_organization_membership_connection =
  ( organization,
    [ `EnterpriseOrganizationMembershipConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_organization_membership_connection.t *)

type enterprise_outside_collaborator_connection =
  (user, [ `EnterpriseOutsideCollaboratorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Enterprise_outside_collaborator_connection.t *)

type enterprise_pending_member_invitation_connection =
  ( organization_invitation,
    [ `EnterprisePendingMemberInvitationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_pending_member_invitation_connection.t *)

type enterprise_repository_info_connection =
  ( enterprise_repository_info,
    [ `EnterpriseRepositoryInfoConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_repository_info_connection.t *)

type enterprise_server_installation_connection =
  ( enterprise_server_installation,
    [ `EnterpriseServerInstallationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_server_installation_connection.t *)

type enterprise_server_installation_membership_connection =
  ( enterprise_server_installation,
    [ `EnterpriseServerInstallationMembershipConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_server_installation_membership_connection.t *)

type enterprise_server_user_account_connection =
  ( enterprise_server_user_account,
    [ `EnterpriseServerUserAccountConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_server_user_account_connection.t *)

type enterprise_server_user_account_email_connection =
  ( enterprise_server_user_account_email,
    [ `EnterpriseServerUserAccountEmailConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_server_user_account_email_connection.t *)

type enterprise_server_user_accounts_upload_connection =
  ( enterprise_server_user_accounts_upload,
    [ `EnterpriseServerUserAccountsUploadConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_server_user_accounts_upload_connection.t *)

type enterprise_team_assigned_organization_connection =
  ( organization,
    [ `EnterpriseTeamAssignedOrganizationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Enterprise_team_assigned_organization_connection.t *)

type enterprise_team_connection =
  (enterprise_team, [ `EnterpriseTeamConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Enterprise_team_connection.t *)

type enterprise_team_member_connection =
  (user, [ `EnterpriseTeamMemberConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Enterprise_team_member_connection.t *)

type environment_connection =
  (environment, [ `EnvironmentConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Environment_connection.t *)

type external_identity_connection =
  (external_identity, [ `ExternalIdentityConnection ]) Graphql_select.connection
(** @canonical Github_graphql.External_identity_connection.t *)

type follower_connection =
  (user, [ `FollowerConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Follower_connection.t *)

type following_connection =
  (user, [ `FollowingConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Following_connection.t *)

type gist_comment_connection =
  (gist_comment, [ `GistCommentConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Gist_comment_connection.t *)

type gist_connection = (gist, [ `GistConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Gist_connection.t *)

type git_actor_connection =
  (git_actor, [ `GitActorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Git_actor_connection.t *)

type ip_allow_list_entry_connection =
  ( ip_allow_list_entry,
    [ `IpAllowListEntryConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Ip_allow_list_entry_connection.t *)

type issue_comment_connection =
  (issue_comment, [ `IssueCommentConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Issue_comment_connection.t *)

type issue_connection = (issue, [ `IssueConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Issue_connection.t *)

type issue_field_value_connection =
  (issue_field_value, [ `IssueFieldValueConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Issue_field_value_connection.t *)

type issue_fields_connection =
  (issue_fields, [ `IssueFieldsConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Issue_fields_connection.t *)

type issue_timeline_connection =
  (issue_timeline_item, [ `IssueTimelineConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Issue_timeline_connection.t *)

type issue_timeline_items_connection =
  ( issue_timeline_items,
    [ `IssueTimelineItemsConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Issue_timeline_items_connection.t *)

type issue_type_connection =
  (issue_type, [ `IssueTypeConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Issue_type_connection.t *)

type label_connection = (label, [ `LabelConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Label_connection.t *)

type language_connection =
  (language, [ `LanguageConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Language_connection.t *)

type linked_branch_connection =
  (linked_branch, [ `LinkedBranchConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Linked_branch_connection.t *)

type mannequin_connection =
  (mannequin, [ `MannequinConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Mannequin_connection.t *)

type marketplace_listing_connection =
  ( marketplace_listing,
    [ `MarketplaceListingConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Marketplace_listing_connection.t *)

type merge_queue_entry_connection =
  (merge_queue_entry, [ `MergeQueueEntryConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Merge_queue_entry_connection.t *)

type milestone_connection =
  (milestone, [ `MilestoneConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Milestone_connection.t *)

type organization_audit_entry_connection =
  ( organization_audit_entry,
    [ `OrganizationAuditEntryConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Organization_audit_entry_connection.t *)

type organization_connection =
  (organization, [ `OrganizationConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Organization_connection.t *)

type organization_enterprise_owner_connection =
  (user, [ `OrganizationEnterpriseOwnerConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Organization_enterprise_owner_connection.t *)

type organization_invitation_connection =
  ( organization_invitation,
    [ `OrganizationInvitationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Organization_invitation_connection.t *)

type organization_member_connection =
  (user, [ `OrganizationMemberConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Organization_member_connection.t *)

type package_connection =
  (package, [ `PackageConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Package_connection.t *)

type package_file_connection =
  (package_file, [ `PackageFileConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Package_file_connection.t *)

type package_version_connection =
  (package_version, [ `PackageVersionConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Package_version_connection.t *)

type pinnable_item_connection =
  (pinnable_item, [ `PinnableItemConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Pinnable_item_connection.t *)

type pinned_discussion_connection =
  (pinned_discussion, [ `PinnedDiscussionConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Pinned_discussion_connection.t *)

type pinned_environment_connection =
  ( pinned_environment,
    [ `PinnedEnvironmentConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pinned_environment_connection.t *)

type pinned_issue_connection =
  (pinned_issue, [ `PinnedIssueConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Pinned_issue_connection.t *)

type planning_status_connection =
  (planning_status, [ `PlanningStatusConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Planning_status_connection.t *)

type project_card_connection =
  (project_card, [ `ProjectCardConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_card_connection.t *)

type project_column_connection =
  (project_column, [ `ProjectColumnConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_column_connection.t *)

type project_connection =
  (project, [ `ProjectConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_connection.t *)

type project_v2_actor_connection =
  (project_v2_actor, [ `ProjectV2ActorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_v2_actor_connection.t *)

type project_v2_connection =
  (project_v2, [ `ProjectV2Connection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_v2_connection.t *)

type project_v2_field_configuration_connection =
  ( project_v2_field_configuration,
    [ `ProjectV2FieldConfigurationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Project_v2_field_configuration_connection.t *)

type project_v2_field_connection =
  (project_v2_field, [ `ProjectV2FieldConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_v2_field_connection.t *)

type project_v2_item_connection =
  (project_v2_item, [ `ProjectV2ItemConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_v2_item_connection.t *)

type project_v2_item_field_value_connection =
  ( project_v2_item_field_value,
    [ `ProjectV2ItemFieldValueConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Project_v2_item_field_value_connection.t *)

type project_v2_sort_by_connection =
  (project_v2_sort_by, [ `ProjectV2SortByConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_v2_sort_by_connection.t *)

type project_v2_sort_by_field_connection =
  ( project_v2_sort_by_field,
    [ `ProjectV2SortByFieldConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Project_v2_sort_by_field_connection.t *)

type project_v2_status_update_connection =
  ( project_v2_status_update,
    [ `ProjectV2StatusUpdateConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Project_v2_status_update_connection.t *)

type project_v2_view_connection =
  (project_v2_view, [ `ProjectV2ViewConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Project_v2_view_connection.t *)

type project_v2_workflow_connection =
  ( project_v2_workflow,
    [ `ProjectV2WorkflowConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Project_v2_workflow_connection.t *)

type public_key_connection =
  (public_key, [ `PublicKeyConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Public_key_connection.t *)

type pull_request_changed_file_connection =
  ( pull_request_changed_file,
    [ `PullRequestChangedFileConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_changed_file_connection.t *)

type pull_request_commit_connection =
  ( pull_request_commit,
    [ `PullRequestCommitConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_commit_connection.t *)

type pull_request_connection =
  (pull_request, [ `PullRequestConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Pull_request_connection.t *)

type pull_request_review_comment_connection =
  ( pull_request_review_comment,
    [ `PullRequestReviewCommentConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_review_comment_connection.t *)

type pull_request_review_connection =
  ( pull_request_review,
    [ `PullRequestReviewConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_review_connection.t *)

type pull_request_review_thread_connection =
  ( pull_request_review_thread,
    [ `PullRequestReviewThreadConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_review_thread_connection.t *)

type pull_request_stack_entry_connection =
  ( pull_request_stack_entry,
    [ `PullRequestStackEntryConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_stack_entry_connection.t *)

type pull_request_timeline_connection =
  ( pull_request_timeline_item,
    [ `PullRequestTimelineConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_timeline_connection.t *)

type pull_request_timeline_items_connection =
  ( pull_request_timeline_items,
    [ `PullRequestTimelineItemsConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Pull_request_timeline_items_connection.t *)

type push_allowance_connection =
  (push_allowance, [ `PushAllowanceConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Push_allowance_connection.t *)

type reacting_user_connection =
  (user, [ `ReactingUserConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Reacting_user_connection.t *)

type reaction_connection =
  (reaction, [ `ReactionConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Reaction_connection.t *)

type reactor_connection =
  (reactor, [ `ReactorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Reactor_connection.t *)

type ref_connection = (ref_2, [ `RefConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Ref_connection.t *)

type release_asset_connection =
  (release_asset, [ `ReleaseAssetConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Release_asset_connection.t *)

type release_connection =
  (release, [ `ReleaseConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Release_connection.t *)

type repository_collaborator_connection =
  (user, [ `RepositoryCollaboratorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Repository_collaborator_connection.t *)

type repository_connection =
  (repository, [ `RepositoryConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Repository_connection.t *)

type repository_custom_property_connection =
  ( repository_custom_property,
    [ `RepositoryCustomPropertyConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Repository_custom_property_connection.t *)

type repository_custom_property_value_connection =
  ( repository_custom_property_value,
    [ `RepositoryCustomPropertyValueConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Repository_custom_property_value_connection.t *)

type repository_invitation_connection =
  ( repository_invitation,
    [ `RepositoryInvitationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Repository_invitation_connection.t *)

type repository_migration_connection =
  ( repository_migration,
    [ `RepositoryMigrationConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Repository_migration_connection.t *)

type repository_rule_connection =
  (repository_rule, [ `RepositoryRuleConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Repository_rule_connection.t *)

type repository_ruleset_bypass_actor_connection =
  ( repository_ruleset_bypass_actor,
    [ `RepositoryRulesetBypassActorConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Repository_ruleset_bypass_actor_connection.t *)

type repository_ruleset_connection =
  ( repository_ruleset,
    [ `RepositoryRulesetConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Repository_ruleset_connection.t *)

type repository_topic_connection =
  (repository_topic, [ `RepositoryTopicConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Repository_topic_connection.t *)

type repository_vulnerability_alert_connection =
  ( repository_vulnerability_alert,
    [ `RepositoryVulnerabilityAlertConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Repository_vulnerability_alert_connection.t *)

type requested_reviewer_connection =
  ( requested_reviewer,
    [ `RequestedReviewerConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Requested_reviewer_connection.t *)

type review_dismissal_allowance_connection =
  ( review_dismissal_allowance,
    [ `ReviewDismissalAllowanceConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Review_dismissal_allowance_connection.t *)

type review_request_connection =
  (review_request, [ `ReviewRequestConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Review_request_connection.t *)

type saved_reply_connection =
  (saved_reply, [ `SavedReplyConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Saved_reply_connection.t *)

type search_result_item_connection =
  ( search_result_item,
    [ `SearchResultItemConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Search_result_item_connection.t *)

type security_advisory_connection =
  (security_advisory, [ `SecurityAdvisoryConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Security_advisory_connection.t *)

type security_vulnerability_connection =
  ( security_vulnerability,
    [ `SecurityVulnerabilityConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Security_vulnerability_connection.t *)

type social_account_connection =
  (social_account, [ `SocialAccountConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Social_account_connection.t *)

type sponsor_and_lifetime_value_connection =
  ( sponsor_and_lifetime_value,
    [ `SponsorAndLifetimeValueConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Sponsor_and_lifetime_value_connection.t *)

type sponsor_connection =
  (sponsor, [ `SponsorConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Sponsor_connection.t *)

type sponsorable_item_connection =
  (sponsorable_item, [ `SponsorableItemConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Sponsorable_item_connection.t *)

type sponsors_activity_connection =
  (sponsors_activity, [ `SponsorsActivityConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Sponsors_activity_connection.t *)

type sponsors_tier_connection =
  (sponsors_tier, [ `SponsorsTierConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Sponsors_tier_connection.t *)

type sponsorship_connection =
  (sponsorship, [ `SponsorshipConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Sponsorship_connection.t *)

type sponsorship_newsletter_connection =
  ( sponsorship_newsletter,
    [ `SponsorshipNewsletterConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Sponsorship_newsletter_connection.t *)

type stargazer_connection =
  (user, [ `StargazerConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Stargazer_connection.t *)

type starred_repository_connection =
  (repository, [ `StarredRepositoryConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Starred_repository_connection.t *)

type status_check_rollup_context_connection =
  ( status_check_rollup_context,
    [ `StatusCheckRollupContextConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Status_check_rollup_context_connection.t *)

type submodule_connection =
  (submodule, [ `SubmoduleConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Submodule_connection.t *)

type suggested_reviewer_actor_connection =
  ( suggested_reviewer_actor,
    [ `SuggestedReviewerActorConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.Suggested_reviewer_actor_connection.t *)

type team_connection = (team, [ `TeamConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Team_connection.t *)

type team_member_connection =
  (user, [ `TeamMemberConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Team_member_connection.t *)

type team_repository_connection =
  (repository, [ `TeamRepositoryConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Team_repository_connection.t *)

type user_connection = (user, [ `UserConnection ]) Graphql_select.connection
(** @canonical Github_graphql.User_connection.t *)

type user_content_edit_connection =
  (user_content_edit, [ `UserContentEditConnection ]) Graphql_select.connection
(** @canonical Github_graphql.User_content_edit_connection.t *)

type user_list_connection =
  (user_list, [ `UserListConnection ]) Graphql_select.connection
(** @canonical Github_graphql.User_list_connection.t *)

type user_list_items_connection =
  (user_list_items, [ `UserListItemsConnection ]) Graphql_select.connection
(** @canonical Github_graphql.User_list_items_connection.t *)

type user_namespace_repository_connection =
  ( user_namespace_repository,
    [ `UserNamespaceRepositoryConnection ] )
  Graphql_select.connection
(** @canonical Github_graphql.User_namespace_repository_connection.t *)

type user_status_connection =
  (user_status, [ `UserStatusConnection ]) Graphql_select.connection
(** @canonical Github_graphql.User_status_connection.t *)

type verifiable_domain_connection =
  (verifiable_domain, [ `VerifiableDomainConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Verifiable_domain_connection.t *)

type workflow_run_connection =
  (workflow_run, [ `WorkflowRunConnection ]) Graphql_select.connection
(** @canonical Github_graphql.Workflow_run_connection.t *)

(* Enums. *)

type actor_type = [ `USER | `TEAM | `Unknown of string ]
(** @canonical Github_graphql.Actor_type.t *)

type audit_log_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Audit_log_order_field.t *)

type check_annotation_level =
  [ `FAILURE | `NOTICE | `WARNING | `Unknown of string ]
(** @canonical Github_graphql.Check_annotation_level.t *)

type check_conclusion_state =
  [ `ACTION_REQUIRED
  | `TIMED_OUT
  | `CANCELLED
  | `FAILURE
  | `SUCCESS
  | `NEUTRAL
  | `SKIPPED
  | `STARTUP_FAILURE
  | `STALE
  | `Unknown of string ]
(** @canonical Github_graphql.Check_conclusion_state.t *)

type check_run_state =
  [ `ACTION_REQUIRED
  | `CANCELLED
  | `COMPLETED
  | `FAILURE
  | `IN_PROGRESS
  | `NEUTRAL
  | `PENDING
  | `QUEUED
  | `SKIPPED
  | `STALE
  | `STARTUP_FAILURE
  | `SUCCESS
  | `TIMED_OUT
  | `WAITING
  | `Unknown of string ]
(** @canonical Github_graphql.Check_run_state.t *)

type check_run_type = [ `ALL | `LATEST | `Unknown of string ]
(** @canonical Github_graphql.Check_run_type.t *)

type check_status_state =
  [ `REQUESTED
  | `QUEUED
  | `IN_PROGRESS
  | `COMPLETED
  | `WAITING
  | `PENDING
  | `Unknown of string ]
(** @canonical Github_graphql.Check_status_state.t *)

type code_quality_severity =
  [ `ERRORS | `WARNINGS | `NOTES | `ALL | `Unknown of string ]
(** @canonical Github_graphql.Code_quality_severity.t *)

type collaborator_affiliation =
  [ `OUTSIDE | `DIRECT | `ALL | `Unknown of string ]
(** @canonical Github_graphql.Collaborator_affiliation.t *)

type comment_author_association =
  [ `MEMBER
  | `OWNER
  | `MANNEQUIN
  | `COLLABORATOR
  | `CONTRIBUTOR
  | `FIRST_TIME_CONTRIBUTOR
  | `FIRST_TIMER
  | `NONE
  | `Unknown of string ]
(** @canonical Github_graphql.Comment_author_association.t *)

type comment_cannot_update_reason =
  [ `ARCHIVED
  | `INSUFFICIENT_ACCESS
  | `LOCKED
  | `LOGIN_REQUIRED
  | `MAINTENANCE
  | `VERIFIED_EMAIL_REQUIRED
  | `DENIED
  | `Unknown of string ]
(** @canonical Github_graphql.Comment_cannot_update_reason.t *)

type commit_contribution_order_field =
  [ `OCCURRED_AT | `COMMIT_COUNT | `Unknown of string ]
(** @canonical Github_graphql.Commit_contribution_order_field.t *)

type comparison_status =
  [ `DIVERGED | `AHEAD | `BEHIND | `IDENTICAL | `Unknown of string ]
(** @canonical Github_graphql.Comparison_status.t *)

type contribution_level =
  [ `NONE
  | `FIRST_QUARTILE
  | `SECOND_QUARTILE
  | `THIRD_QUARTILE
  | `FOURTH_QUARTILE
  | `Unknown of string ]
(** @canonical Github_graphql.Contribution_level.t *)

type copilot_code_review_effort =
  [ `LITE | `BALANCED | `MAX | `ADAPTIVE | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_effort.t *)

type copilot_code_review_effort_level =
  [ `LITE | `BALANCED | `MAX | `ADAPTIVE | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_effort_level.t *)

type copilot_code_review_request_reason =
  [ `ACTOR_INELIGIBLE
  | `REPOSITORY_INELIGIBLE
  | `APP_NOT_INSTALLED
  | `NO_QUOTA_REMAINING
  | `LICENSED_ORGANIZATION_UNAVAILABLE
  | `REQUEST_CONFLICT
  | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_request_reason.t *)

type copilot_code_review_runner_configured_by =
  [ `CODE_REVIEW | `CODING_AGENT | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_runner_configured_by.t *)

type copilot_code_review_runner_type =
  [ `STANDARD | `LABELED | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_runner_type.t *)

type copilot_code_review_severity =
  [ `LOW | `MEDIUM | `HIGH | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_severity.t *)

type copilot_code_review_severity_filter =
  [ `NO_FILTER | `LOW | `LOW_AND_MEDIUM | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_severity_filter.t *)

type copilot_code_review_source_kind =
  [ `CUSTOM_INSTRUCTIONS | `MCP | `SKILL | `Unknown of string ]
(** @canonical Github_graphql.Copilot_code_review_source_kind.t *)

type custom_property_value_type =
  [ `STRING
  | `MULTI_SELECT
  | `SINGLE_SELECT
  | `TRUE_FALSE
  | `URL
  | `Unknown of string ]
(** @canonical Github_graphql.Custom_property_value_type.t *)

type default_repository_permission_field =
  [ `NONE | `READ | `WRITE | `ADMIN | `Unknown of string ]
(** @canonical Github_graphql.Default_repository_permission_field.t *)

type dependency_graph_ecosystem =
  [ `RUBYGEMS
  | `NPM
  | `PIP
  | `MAVEN
  | `NUGET
  | `COMPOSER
  | `GO
  | `ACTIONS
  | `RUST
  | `PUB
  | `SWIFT
  | `Unknown of string ]
(** @canonical Github_graphql.Dependency_graph_ecosystem.t *)

type deployment_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Deployment_order_field.t *)

type deployment_protection_rule_type =
  [ `REQUIRED_REVIEWERS | `WAIT_TIMER | `BRANCH_POLICY | `Unknown of string ]
(** @canonical Github_graphql.Deployment_protection_rule_type.t *)

type deployment_review_state = [ `APPROVED | `REJECTED | `Unknown of string ]
(** @canonical Github_graphql.Deployment_review_state.t *)

type deployment_state =
  [ `ABANDONED
  | `ACTIVE
  | `DESTROYED
  | `ERROR
  | `FAILURE
  | `INACTIVE
  | `PENDING
  | `SUCCESS
  | `QUEUED
  | `IN_PROGRESS
  | `WAITING
  | `Unknown of string ]
(** @canonical Github_graphql.Deployment_state.t *)

type deployment_status_state =
  [ `PENDING
  | `SUCCESS
  | `FAILURE
  | `INACTIVE
  | `ERROR
  | `QUEUED
  | `IN_PROGRESS
  | `WAITING
  | `Unknown of string ]
(** @canonical Github_graphql.Deployment_status_state.t *)

type diff_side = [ `LEFT | `RIGHT | `Unknown of string ]
(** @canonical Github_graphql.Diff_side.t *)

type discussion_close_reason =
  [ `RESOLVED | `OUTDATED | `DUPLICATE | `Unknown of string ]
(** @canonical Github_graphql.Discussion_close_reason.t *)

type discussion_order_field = [ `CREATED_AT | `UPDATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Discussion_order_field.t *)

type discussion_poll_option_order_field =
  [ `AUTHORED_ORDER | `VOTE_COUNT | `Unknown of string ]
(** @canonical Github_graphql.Discussion_poll_option_order_field.t *)

type discussion_state = [ `OPEN | `CLOSED | `Unknown of string ]
(** @canonical Github_graphql.Discussion_state.t *)

type discussion_state_reason =
  [ `RESOLVED | `OUTDATED | `DUPLICATE | `REOPENED | `Unknown of string ]
(** @canonical Github_graphql.Discussion_state_reason.t *)

type dismiss_reason =
  [ `FIX_STARTED
  | `NO_BANDWIDTH
  | `TOLERABLE_RISK
  | `INACCURATE
  | `NOT_USED
  | `Unknown of string ]
(** @canonical Github_graphql.Dismiss_reason.t *)

type enterprise_administrator_invitation_order_field =
  [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_administrator_invitation_order_field.t *)

type enterprise_administrator_role =
  [ `OWNER | `BILLING_MANAGER | `UNAFFILIATED | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_administrator_role.t *)

type enterprise_allow_private_repository_forking_policy_value =
  [ `ENTERPRISE_ORGANIZATIONS
  | `SAME_ORGANIZATION
  | `SAME_ORGANIZATION_USER_ACCOUNTS
  | `ENTERPRISE_ORGANIZATIONS_USER_ACCOUNTS
  | `USER_ACCOUNTS
  | `EVERYWHERE
  | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_allow_private_repository_forking_policy_value.t *)

type enterprise_copilot_code_review_policy_state =
  [ `ENABLED_FOR_ALL_ORGANIZATIONS
  | `DISABLED_FOR_ALL_ORGANIZATIONS
  | `CONFIGURED_BY_ORGANIZATION_ADMINS
  | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_copilot_code_review_policy_state.t *)

type enterprise_default_repository_permission_setting_value =
  [ `NO_POLICY | `ADMIN | `WRITE | `READ | `NONE | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_default_repository_permission_setting_value.t *)

type enterprise_disallowed_methods_setting_value =
  [ `INSECURE | `NO_POLICY | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_disallowed_methods_setting_value.t *)

type enterprise_enabled_disabled_setting_value =
  [ `ENABLED | `DISABLED | `NO_POLICY | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_enabled_disabled_setting_value.t *)

type enterprise_enabled_setting_value =
  [ `ENABLED | `NO_POLICY | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_enabled_setting_value.t *)

type enterprise_member_invitation_order_field =
  [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_member_invitation_order_field.t *)

type enterprise_member_order_field =
  [ `LOGIN | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_member_order_field.t *)

type enterprise_members_can_create_repositories_setting_value =
  [ `NO_POLICY | `ALL | `PUBLIC | `PRIVATE | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_members_can_create_repositories_setting_value.t *)

type enterprise_members_can_make_purchases_setting_value =
  [ `ENABLED | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_members_can_make_purchases_setting_value.t *)

type enterprise_membership_type =
  [ `ALL | `ADMIN | `BILLING_MANAGER | `ORG_MEMBERSHIP | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_membership_type.t *)

type enterprise_order_field = [ `NAME | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_order_field.t *)

type enterprise_server_installation_order_field =
  [ `HOST_NAME | `CUSTOMER_NAME | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_server_installation_order_field.t *)

type enterprise_server_user_account_email_order_field =
  [ `EMAIL | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_server_user_account_email_order_field.t *)

type enterprise_server_user_account_order_field =
  [ `LOGIN | `REMOTE_CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_server_user_account_order_field.t *)

type enterprise_server_user_accounts_upload_order_field =
  [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_server_user_accounts_upload_order_field.t *)

type enterprise_server_user_accounts_upload_sync_state =
  [ `PENDING | `SUCCESS | `FAILURE | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_server_user_accounts_upload_sync_state.t *)

type enterprise_team_member_order_field =
  [ `ID | `LOGIN | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_team_member_order_field.t *)

type enterprise_team_order_field =
  [ `ID | `NAME | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_team_order_field.t *)

type enterprise_team_organization_order_field =
  [ `ID | `LOGIN | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_team_organization_order_field.t *)

type enterprise_team_organization_selection_type =
  [ `DISABLED | `ALL | `SELECTED | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_team_organization_selection_type.t *)

type enterprise_user_account_membership_role =
  [ `MEMBER | `OWNER | `UNAFFILIATED | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_user_account_membership_role.t *)

type enterprise_user_deployment = [ `CLOUD | `SERVER | `Unknown of string ]
(** @canonical Github_graphql.Enterprise_user_deployment.t *)

type environment_order_field = [ `NAME | `Unknown of string ]
(** @canonical Github_graphql.Environment_order_field.t *)

type environment_pinned_filter_field =
  [ `ALL | `ONLY | `NONE | `Unknown of string ]
(** @canonical Github_graphql.Environment_pinned_filter_field.t *)

type file_viewed_state =
  [ `DISMISSED | `VIEWED | `UNVIEWED | `Unknown of string ]
(** @canonical Github_graphql.File_viewed_state.t *)

type funding_platform =
  [ `GITHUB
  | `PATREON
  | `OPEN_COLLECTIVE
  | `KO_FI
  | `TIDELIFT
  | `COMMUNITY_BRIDGE
  | `LIBERAPAY
  | `ISSUEHUNT
  | `LFX_CROWDFUNDING
  | `POLAR
  | `BUY_ME_A_COFFEE
  | `THANKS_DEV
  | `CUSTOM
  | `Unknown of string ]
(** @canonical Github_graphql.Funding_platform.t *)

type gist_order_field =
  [ `CREATED_AT | `UPDATED_AT | `PUSHED_AT | `Unknown of string ]
(** @canonical Github_graphql.Gist_order_field.t *)

type gist_privacy = [ `PUBLIC | `SECRET | `ALL | `Unknown of string ]
(** @canonical Github_graphql.Gist_privacy.t *)

type git_signature_state =
  [ `VALID
  | `INVALID
  | `MALFORMED_SIG
  | `UNKNOWN_KEY
  | `BAD_EMAIL
  | `UNVERIFIED_EMAIL
  | `NO_USER
  | `UNKNOWN_SIG_TYPE
  | `UNSIGNED
  | `GPGVERIFY_UNAVAILABLE
  | `GPGVERIFY_ERROR
  | `NOT_SIGNING_KEY
  | `EXPIRED_KEY
  | `OCSP_PENDING
  | `OCSP_ERROR
  | `BAD_CERT
  | `OCSP_REVOKED
  | `Unknown of string ]
(** @canonical Github_graphql.Git_signature_state.t *)

type identity_provider_configuration_state =
  [ `ENFORCED | `CONFIGURED | `UNCONFIGURED | `Unknown of string ]
(** @canonical Github_graphql.Identity_provider_configuration_state.t *)

type ip_allow_list_enabled_setting_value =
  [ `ENABLED | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Ip_allow_list_enabled_setting_value.t *)

type ip_allow_list_entry_order_field =
  [ `CREATED_AT | `ALLOW_LIST_VALUE | `Unknown of string ]
(** @canonical Github_graphql.Ip_allow_list_entry_order_field.t *)

type ip_allow_list_for_installed_apps_enabled_setting_value =
  [ `ENABLED | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Ip_allow_list_for_installed_apps_enabled_setting_value.t *)

type ip_allow_list_user_level_enforcement_enabled_setting_value =
  [ `ENABLED | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Ip_allow_list_user_level_enforcement_enabled_setting_value.t *)

type issue_closed_state_reason =
  [ `COMPLETED | `NOT_PLANNED | `DUPLICATE | `Unknown of string ]
(** @canonical Github_graphql.Issue_closed_state_reason.t *)

type issue_comment_order_field = [ `UPDATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Issue_comment_order_field.t *)

type issue_creation_policy = [ `ALL | `COLLABORATORS_ONLY | `Unknown of string ]
(** @canonical Github_graphql.Issue_creation_policy.t *)

type issue_dependency_order_field =
  [ `DEPENDENCY_ADDED_AT | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Issue_dependency_order_field.t *)

type issue_event_confidence_level =
  [ `LOW | `MEDIUM | `HIGH | `Unknown of string ]
(** @canonical Github_graphql.Issue_event_confidence_level.t *)

type issue_field_data_type =
  [ `TEXT
  | `SINGLE_SELECT
  | `DATE
  | `NUMBER
  | `MULTI_SELECT
  | `Unknown of string ]
(** @canonical Github_graphql.Issue_field_data_type.t *)

type issue_field_order_field = [ `CREATED_AT | `NAME | `Unknown of string ]
(** @canonical Github_graphql.Issue_field_order_field.t *)

type issue_field_single_select_option_color =
  [ `GRAY
  | `BLUE
  | `GREEN
  | `YELLOW
  | `ORANGE
  | `RED
  | `PINK
  | `PURPLE
  | `Unknown of string ]
(** @canonical Github_graphql.Issue_field_single_select_option_color.t *)

type issue_field_update_operation =
  [ `SET | `ADD | `REMOVE | `CLEAR | `Unknown of string ]
(** @canonical Github_graphql.Issue_field_update_operation.t *)

type issue_field_visibility =
  [ `ORG_ONLY | `RESTRICTED | `ALL | `Unknown of string ]
(** @canonical Github_graphql.Issue_field_visibility.t *)

type issue_order_field =
  [ `CREATED_AT | `UPDATED_AT | `COMMENTS | `Unknown of string ]
(** @canonical Github_graphql.Issue_order_field.t *)

type issue_relates_to_order_field =
  [ `RELATES_TO_ADDED_AT | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Issue_relates_to_order_field.t *)

type issue_search_type = [ `LEXICAL | `SEMANTIC | `HYBRID | `Unknown of string ]
(** @canonical Github_graphql.Issue_search_type.t *)

type issue_state = [ `OPEN | `CLOSED | `Unknown of string ]
(** @canonical Github_graphql.Issue_state.t *)

type issue_state_reason =
  [ `REOPENED | `NOT_PLANNED | `COMPLETED | `DUPLICATE | `Unknown of string ]
(** @canonical Github_graphql.Issue_state_reason.t *)

type issue_timeline_items_item_type =
  [ `ISSUE_COMMENT
  | `CROSS_REFERENCED_EVENT
  | `ADDED_TO_PROJECT_EVENT
  | `ADDED_TO_PROJECT_V2_EVENT
  | `ASSIGNED_EVENT
  | `CLOSED_EVENT
  | `COMMENT_DELETED_EVENT
  | `CONNECTED_EVENT
  | `CONVERTED_FROM_DRAFT_EVENT
  | `CONVERTED_NOTE_TO_ISSUE_EVENT
  | `CONVERTED_TO_DISCUSSION_EVENT
  | `DEMILESTONED_EVENT
  | `DISCONNECTED_EVENT
  | `LABELED_EVENT
  | `LOCKED_EVENT
  | `MARKED_AS_DUPLICATE_EVENT
  | `MENTIONED_EVENT
  | `MILESTONED_EVENT
  | `MOVED_COLUMNS_IN_PROJECT_EVENT
  | `PINNED_EVENT
  | `PROJECT_V2_ITEM_STATUS_CHANGED_EVENT
  | `REFERENCED_EVENT
  | `REMOVED_FROM_PROJECT_EVENT
  | `REMOVED_FROM_PROJECT_V2_EVENT
  | `RENAMED_TITLE_EVENT
  | `REOPENED_EVENT
  | `SUBSCRIBED_EVENT
  | `TRANSFERRED_EVENT
  | `UNASSIGNED_EVENT
  | `UNLABELED_EVENT
  | `UNLOCKED_EVENT
  | `USER_BLOCKED_EVENT
  | `UNMARKED_AS_DUPLICATE_EVENT
  | `UNPINNED_EVENT
  | `UNSUBSCRIBED_EVENT
  | `ISSUE_COMMENT_PINNED_EVENT
  | `ISSUE_COMMENT_UNPINNED_EVENT
  | `ISSUE_TYPE_ADDED_EVENT
  | `ISSUE_TYPE_REMOVED_EVENT
  | `ISSUE_TYPE_CHANGED_EVENT
  | `ISSUE_FIELD_ADDED_EVENT
  | `ISSUE_FIELD_REMOVED_EVENT
  | `ISSUE_FIELD_CHANGED_EVENT
  | `SUB_ISSUE_ADDED_EVENT
  | `SUB_ISSUE_REMOVED_EVENT
  | `PARENT_ISSUE_ADDED_EVENT
  | `PARENT_ISSUE_REMOVED_EVENT
  | `BLOCKED_BY_ADDED_EVENT
  | `BLOCKING_ADDED_EVENT
  | `BLOCKED_BY_REMOVED_EVENT
  | `BLOCKING_REMOVED_EVENT
  | `Unknown of string ]
(** @canonical Github_graphql.Issue_timeline_items_item_type.t *)

type issue_type_color =
  [ `GRAY
  | `BLUE
  | `GREEN
  | `YELLOW
  | `ORANGE
  | `RED
  | `PINK
  | `PURPLE
  | `Unknown of string ]
(** @canonical Github_graphql.Issue_type_color.t *)

type issue_type_order_field = [ `CREATED_AT | `NAME | `Unknown of string ]
(** @canonical Github_graphql.Issue_type_order_field.t *)

type label_order_field =
  [ `NAME | `CREATED_AT | `ISSUE_COUNT | `Unknown of string ]
(** @canonical Github_graphql.Label_order_field.t *)

type language_order_field = [ `SIZE | `Unknown of string ]
(** @canonical Github_graphql.Language_order_field.t *)

type lexical_fallback_reason =
  [ `QUOTED_TEXT
  | `NO_TEXT_TERMS
  | `SERVER_ERROR
  | `ONLY_NON_SEMANTIC_FIELDS_REQUESTED
  | `OR_BOOLEAN_NOT_SUPPORTED
  | `NON_ISSUE_TARGET
  | `NO_ACCESSIBLE_REPOS
  | `Unknown of string ]
(** @canonical Github_graphql.Lexical_fallback_reason.t *)

type lock_reason =
  [ `OFF_TOPIC | `TOO_HEATED | `RESOLVED | `SPAM | `Unknown of string ]
(** @canonical Github_graphql.Lock_reason.t *)

type mannequin_order_field = [ `LOGIN | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Mannequin_order_field.t *)

type merge_commit_message =
  [ `PR_TITLE | `PR_BODY | `BLANK | `Unknown of string ]
(** @canonical Github_graphql.Merge_commit_message.t *)

type merge_commit_title = [ `PR_TITLE | `MERGE_MESSAGE | `Unknown of string ]
(** @canonical Github_graphql.Merge_commit_title.t *)

type merge_queue_entry_state =
  [ `QUEUED
  | `AWAITING_CHECKS
  | `MERGEABLE
  | `UNMERGEABLE
  | `LOCKED
  | `Unknown of string ]
(** @canonical Github_graphql.Merge_queue_entry_state.t *)

type merge_queue_grouping_strategy =
  [ `ALLGREEN | `HEADGREEN | `Unknown of string ]
(** @canonical Github_graphql.Merge_queue_grouping_strategy.t *)

type merge_queue_merge_method =
  [ `MERGE | `SQUASH | `REBASE | `Unknown of string ]
(** @canonical Github_graphql.Merge_queue_merge_method.t *)

type merge_queue_merging_strategy =
  [ `ALLGREEN | `HEADGREEN | `Unknown of string ]
(** @canonical Github_graphql.Merge_queue_merging_strategy.t *)

type merge_state_status =
  [ `DIRTY
  | `UNKNOWN
  | `BLOCKED
  | `BEHIND
  | `DRAFT
  | `UNSTABLE
  | `HAS_HOOKS
  | `CLEAN
  | `Unknown of string ]
(** @canonical Github_graphql.Merge_state_status.t *)

type mergeable_state =
  [ `MERGEABLE | `CONFLICTING | `UNKNOWN | `Unknown of string ]
(** @canonical Github_graphql.Mergeable_state.t *)

type migration_source_type =
  [ `AZURE_DEVOPS
  | `BITBUCKET_SERVER
  | `GITHUB_ARCHIVE
  | `GITLAB
  | `Unknown of string ]
(** @canonical Github_graphql.Migration_source_type.t *)

type migration_state =
  [ `NOT_STARTED
  | `QUEUED
  | `IN_PROGRESS
  | `SUCCEEDED
  | `FAILED
  | `PENDING_VALIDATION
  | `FAILED_VALIDATION
  | `Unknown of string ]
(** @canonical Github_graphql.Migration_state.t *)

type milestone_order_field =
  [ `DUE_DATE | `CREATED_AT | `UPDATED_AT | `NUMBER | `Unknown of string ]
(** @canonical Github_graphql.Milestone_order_field.t *)

type milestone_state = [ `OPEN | `CLOSED | `Unknown of string ]
(** @canonical Github_graphql.Milestone_state.t *)

type notification_restriction_setting_value =
  [ `ENABLED | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Notification_restriction_setting_value.t *)

type oidc_provider_type = [ `AAD | `Unknown of string ]
(** @canonical Github_graphql.Oidc_provider_type.t *)

type oauth_application_create_audit_entry_state =
  [ `ACTIVE | `SUSPENDED | `PENDING_DELETION | `Unknown of string ]
(** @canonical Github_graphql.Oauth_application_create_audit_entry_state.t *)

type operation_type =
  [ `ACCESS
  | `AUTHENTICATION
  | `CREATE
  | `MODIFY
  | `REMOVE
  | `RESTORE
  | `TRANSFER
  | `Unknown of string ]
(** @canonical Github_graphql.Operation_type.t *)

type order_direction = [ `ASC | `DESC | `Unknown of string ]
(** @canonical Github_graphql.Order_direction.t *)

type org_add_member_audit_entry_permission =
  [ `READ | `ADMIN | `Unknown of string ]
(** @canonical Github_graphql.Org_add_member_audit_entry_permission.t *)

type org_create_audit_entry_billing_plan =
  [ `FREE
  | `BUSINESS
  | `BUSINESS_PLUS
  | `UNLIMITED
  | `TIERED_PER_SEAT
  | `Unknown of string ]
(** @canonical Github_graphql.Org_create_audit_entry_billing_plan.t *)

type org_enterprise_owner_order_field = [ `LOGIN | `Unknown of string ]
(** @canonical Github_graphql.Org_enterprise_owner_order_field.t *)

type org_remove_billing_manager_audit_entry_reason =
  [ `TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE
  | `SAML_EXTERNAL_IDENTITY_MISSING
  | `SAML_SSO_ENFORCEMENT_REQUIRES_EXTERNAL_IDENTITY
  | `Unknown of string ]
(** @canonical Github_graphql.Org_remove_billing_manager_audit_entry_reason.t *)

type org_remove_member_audit_entry_membership_type =
  [ `SUSPENDED
  | `DIRECT_MEMBER
  | `ADMIN
  | `BILLING_MANAGER
  | `UNAFFILIATED
  | `OUTSIDE_COLLABORATOR
  | `Unknown of string ]
(** @canonical Github_graphql.Org_remove_member_audit_entry_membership_type.t *)

type org_remove_member_audit_entry_reason =
  [ `TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE
  | `SAML_EXTERNAL_IDENTITY_MISSING
  | `SAML_SSO_ENFORCEMENT_REQUIRES_EXTERNAL_IDENTITY
  | `USER_ACCOUNT_DELETED
  | `TWO_FACTOR_ACCOUNT_RECOVERY
  | `Unknown of string ]
(** @canonical Github_graphql.Org_remove_member_audit_entry_reason.t *)

type org_remove_outside_collaborator_audit_entry_membership_type =
  [ `OUTSIDE_COLLABORATOR
  | `UNAFFILIATED
  | `BILLING_MANAGER
  | `Unknown of string ]
(** @canonical Github_graphql.Org_remove_outside_collaborator_audit_entry_membership_type.t *)

type org_remove_outside_collaborator_audit_entry_reason =
  [ `TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE
  | `SAML_EXTERNAL_IDENTITY_MISSING
  | `Unknown of string ]
(** @canonical Github_graphql.Org_remove_outside_collaborator_audit_entry_reason.t *)

type org_update_default_repository_permission_audit_entry_permission =
  [ `READ | `WRITE | `ADMIN | `NONE | `Unknown of string ]
(** @canonical Github_graphql.Org_update_default_repository_permission_audit_entry_permission.t *)

type org_update_member_audit_entry_permission =
  [ `READ | `ADMIN | `Unknown of string ]
(** @canonical Github_graphql.Org_update_member_audit_entry_permission.t *)

type org_update_member_repository_creation_permission_audit_entry_visibility =
  [ `ALL
  | `PUBLIC
  | `NONE
  | `PRIVATE
  | `INTERNAL
  | `PUBLIC_INTERNAL
  | `PRIVATE_INTERNAL
  | `PUBLIC_PRIVATE
  | `Unknown of string ]
(** @canonical Github_graphql.Org_update_member_repository_creation_permission_audit_entry_visibility.t *)

type organization_copilot_code_review_effort_setting =
  [ `INHERIT | `LITE | `BALANCED | `MAX | `ADAPTIVE | `Unknown of string ]
(** @canonical Github_graphql.Organization_copilot_code_review_effort_setting.t *)

type organization_copilot_code_review_policy_conflict =
  [ `POLICY_MANAGED_BY_ENTERPRISE | `Unknown of string ]
(** @canonical Github_graphql.Organization_copilot_code_review_policy_conflict.t *)

type organization_copilot_code_review_policy_manager =
  [ `ENTERPRISE | `ORGANIZATION | `Unknown of string ]
(** @canonical Github_graphql.Organization_copilot_code_review_policy_manager.t *)

type organization_copilot_code_review_policy_state =
  [ `ENABLED | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Organization_copilot_code_review_policy_state.t *)

type organization_copilot_code_review_settings_conflict =
  [ `SETTING_NOT_EDITABLE | `Unknown of string ]
(** @canonical Github_graphql.Organization_copilot_code_review_settings_conflict.t *)

type organization_invitation_role =
  [ `DIRECT_MEMBER
  | `ADMIN
  | `BILLING_MANAGER
  | `REINSTATE
  | `Unknown of string ]
(** @canonical Github_graphql.Organization_invitation_role.t *)

type organization_invitation_source =
  [ `UNKNOWN
  | `MEMBER
  | `SCIM
  | `ENTERPRISE_ORGANIZATION_CREATION
  | `Unknown of string ]
(** @canonical Github_graphql.Organization_invitation_source.t *)

type organization_invitation_type = [ `USER | `EMAIL | `Unknown of string ]
(** @canonical Github_graphql.Organization_invitation_type.t *)

type organization_member_role = [ `MEMBER | `ADMIN | `Unknown of string ]
(** @canonical Github_graphql.Organization_member_role.t *)

type organization_members_can_create_repositories_setting_value =
  [ `ALL | `PRIVATE | `INTERNAL | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Organization_members_can_create_repositories_setting_value.t *)

type organization_migration_state =
  [ `NOT_STARTED
  | `QUEUED
  | `IN_PROGRESS
  | `PRE_REPO_MIGRATION
  | `REPO_MIGRATION
  | `POST_REPO_MIGRATION
  | `SUCCEEDED
  | `FAILED
  | `PENDING_VALIDATION
  | `FAILED_VALIDATION
  | `Unknown of string ]
(** @canonical Github_graphql.Organization_migration_state.t *)

type organization_order_field = [ `CREATED_AT | `LOGIN | `Unknown of string ]
(** @canonical Github_graphql.Organization_order_field.t *)

type package_file_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Package_file_order_field.t *)

type package_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Package_order_field.t *)

type package_type =
  [ `NPM
  | `RUBYGEMS
  | `MAVEN
  | `DOCKER
  | `DEBIAN
  | `NUGET
  | `PYPI
  | `Unknown of string ]
(** @canonical Github_graphql.Package_type.t *)

type package_version_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Package_version_order_field.t *)

type patch_status =
  [ `ADDED
  | `DELETED
  | `RENAMED
  | `COPIED
  | `MODIFIED
  | `CHANGED
  | `Unknown of string ]
(** @canonical Github_graphql.Patch_status.t *)

type pending_issue_suggestion_kind =
  [ `TYPE | `LABEL | `FIELD | `ASSIGNEE | `CLOSE | `Unknown of string ]
(** @canonical Github_graphql.Pending_issue_suggestion_kind.t *)

type pinnable_item_type =
  [ `REPOSITORY
  | `GIST
  | `ISSUE
  | `PROJECT
  | `PULL_REQUEST
  | `USER
  | `ORGANIZATION
  | `TEAM
  | `Unknown of string ]
(** @canonical Github_graphql.Pinnable_item_type.t *)

type pinned_discussion_gradient =
  [ `RED_ORANGE
  | `BLUE_MINT
  | `BLUE_PURPLE
  | `PINK_BLUE
  | `PURPLE_CORAL
  | `Unknown of string ]
(** @canonical Github_graphql.Pinned_discussion_gradient.t *)

type pinned_discussion_pattern =
  [ `DOT_FILL
  | `PLUS
  | `ZAP
  | `CHEVRON_UP
  | `DOT
  | `HEART_FILL
  | `Unknown of string ]
(** @canonical Github_graphql.Pinned_discussion_pattern.t *)

type pinned_environment_order_field = [ `POSITION | `Unknown of string ]
(** @canonical Github_graphql.Pinned_environment_order_field.t *)

type pinned_issue_field_order_field = [ `POSITION | `Unknown of string ]
(** @canonical Github_graphql.Pinned_issue_field_order_field.t *)

type project_card_archived_state =
  [ `ARCHIVED | `NOT_ARCHIVED | `Unknown of string ]
(** @canonical Github_graphql.Project_card_archived_state.t *)

type project_card_state =
  [ `CONTENT_ONLY | `NOTE_ONLY | `REDACTED | `Unknown of string ]
(** @canonical Github_graphql.Project_card_state.t *)

type project_column_purpose =
  [ `TODO | `IN_PROGRESS | `DONE | `Unknown of string ]
(** @canonical Github_graphql.Project_column_purpose.t *)

type project_order_field =
  [ `CREATED_AT | `UPDATED_AT | `NAME | `Unknown of string ]
(** @canonical Github_graphql.Project_order_field.t *)

type project_state = [ `OPEN | `CLOSED | `Unknown of string ]
(** @canonical Github_graphql.Project_state.t *)

type project_template =
  [ `BASIC_KANBAN
  | `AUTOMATED_KANBAN_V2
  | `AUTOMATED_REVIEWS_KANBAN
  | `BUG_TRIAGE
  | `Unknown of string ]
(** @canonical Github_graphql.Project_template.t *)

type project_v2_custom_field_type =
  [ `TEXT
  | `SINGLE_SELECT
  | `MULTI_SELECT
  | `NUMBER
  | `DATE
  | `ITERATION
  | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_custom_field_type.t *)

type project_v2_field_order_field =
  [ `POSITION | `CREATED_AT | `NAME | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_field_order_field.t *)

type project_v2_field_type =
  [ `ASSIGNEES
  | `LINKED_PULL_REQUESTS
  | `REVIEWERS
  | `LABELS
  | `MILESTONE
  | `REPOSITORY
  | `TITLE
  | `TEXT
  | `SINGLE_SELECT
  | `MULTI_SELECT
  | `NUMBER
  | `DATE
  | `ITERATION
  | `TRACKS
  | `TRACKED_BY
  | `ISSUE_TYPE
  | `PARENT_ISSUE
  | `SUB_ISSUES_PROGRESS
  | `CREATED
  | `UPDATED
  | `CLOSED
  | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_field_type.t *)

type project_v2_item_archived_state =
  [ `ARCHIVED | `NOT_ARCHIVED | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_item_archived_state.t *)

type project_v2_item_field_value_order_field = [ `POSITION | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_item_field_value_order_field.t *)

type project_v2_item_order_field = [ `POSITION | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_item_order_field.t *)

type project_v2_item_type =
  [ `ISSUE | `PULL_REQUEST | `DRAFT_ISSUE | `REDACTED | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_item_type.t *)

type project_v2_order_field =
  [ `TITLE | `NUMBER | `UPDATED_AT | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_order_field.t *)

type project_v2_permission_level =
  [ `READ | `WRITE | `ADMIN | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_permission_level.t *)

type project_v2_roles =
  [ `NONE | `READER | `WRITER | `ADMIN | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_roles.t *)

type project_v2_single_select_field_option_color =
  [ `GRAY
  | `BLUE
  | `GREEN
  | `YELLOW
  | `ORANGE
  | `RED
  | `PINK
  | `PURPLE
  | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_single_select_field_option_color.t *)

type project_v2_state = [ `OPEN | `CLOSED | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_state.t *)

type project_v2_status_update_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_status_update_order_field.t *)

type project_v2_status_update_status =
  [ `INACTIVE
  | `ON_TRACK
  | `AT_RISK
  | `OFF_TRACK
  | `COMPLETE
  | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_status_update_status.t *)

type project_v2_view_layout =
  [ `BOARD_LAYOUT | `TABLE_LAYOUT | `ROADMAP_LAYOUT | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_view_layout.t *)

type project_v2_view_order_field =
  [ `POSITION | `CREATED_AT | `NAME | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_view_order_field.t *)

type project_v2_workflows_order_field =
  [ `NAME | `NUMBER | `UPDATED_AT | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Project_v2_workflows_order_field.t *)

type pull_request_allowed_merge_methods =
  [ `MERGE | `SQUASH | `REBASE | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_allowed_merge_methods.t *)

type pull_request_branch_update_method =
  [ `MERGE | `REBASE | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_branch_update_method.t *)

type pull_request_creation_policy =
  [ `ALL | `COLLABORATORS_ONLY | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_creation_policy.t *)

type pull_request_merge_method =
  [ `MERGE | `SQUASH | `REBASE | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_merge_method.t *)

type pull_request_order_field =
  [ `CREATED_AT | `UPDATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_order_field.t *)

type pull_request_review_comment_state =
  [ `PENDING | `SUBMITTED | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_review_comment_state.t *)

type pull_request_review_decision =
  [ `CHANGES_REQUESTED | `APPROVED | `REVIEW_REQUIRED | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_review_decision.t *)

type pull_request_review_event =
  [ `COMMENT | `APPROVE | `REQUEST_CHANGES | `DISMISS | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_review_event.t *)

type pull_request_review_state =
  [ `PENDING
  | `COMMENTED
  | `APPROVED
  | `CHANGES_REQUESTED
  | `DISMISSED
  | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_review_state.t *)

type pull_request_review_thread_resolution_reason =
  [ `ADDRESSED | `WONT_FIX | `INVALID | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_review_thread_resolution_reason.t *)

type pull_request_review_thread_subject_type =
  [ `LINE | `FILE | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_review_thread_subject_type.t *)

type pull_request_state = [ `OPEN | `CLOSED | `MERGED | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_state.t *)

type pull_request_timeline_items_item_type =
  [ `PULL_REQUEST_COMMIT
  | `PULL_REQUEST_COMMIT_COMMENT_THREAD
  | `PULL_REQUEST_REVIEW
  | `PULL_REQUEST_REVIEW_THREAD
  | `PULL_REQUEST_REVISION_MARKER
  | `ADDED_TO_MERGE_QUEUE_EVENT
  | `ADDED_TO_STACK_EVENT
  | `ARCHIVED_EVENT
  | `AUTOMATIC_BASE_CHANGE_FAILED_EVENT
  | `AUTOMATIC_BASE_CHANGE_SUCCEEDED_EVENT
  | `AUTO_MERGE_DISABLED_EVENT
  | `AUTO_MERGE_ENABLED_EVENT
  | `AUTO_REBASE_ENABLED_EVENT
  | `AUTO_SQUASH_ENABLED_EVENT
  | `BASE_REF_CHANGED_EVENT
  | `BASE_REF_FORCE_PUSHED_EVENT
  | `BASE_REF_DELETED_EVENT
  | `CONVERT_TO_DRAFT_EVENT
  | `DEPLOYED_EVENT
  | `DEPLOYMENT_ENVIRONMENT_CHANGED_EVENT
  | `HEAD_REF_DELETED_EVENT
  | `HEAD_REF_FORCE_PUSHED_EVENT
  | `HEAD_REF_RESTORED_EVENT
  | `MERGED_EVENT
  | `READY_FOR_REVIEW_EVENT
  | `REMOVED_FROM_MERGE_QUEUE_EVENT
  | `REMOVED_FROM_STACK_EVENT
  | `REVIEW_DISMISSED_EVENT
  | `REVIEW_REQUESTED_EVENT
  | `REVIEW_REQUEST_REMOVED_EVENT
  | `UNARCHIVED_EVENT
  | `ISSUE_COMMENT
  | `CROSS_REFERENCED_EVENT
  | `ADDED_TO_PROJECT_EVENT
  | `ADDED_TO_PROJECT_V2_EVENT
  | `ASSIGNED_EVENT
  | `CLOSED_EVENT
  | `COMMENT_DELETED_EVENT
  | `CONNECTED_EVENT
  | `CONVERTED_FROM_DRAFT_EVENT
  | `CONVERTED_NOTE_TO_ISSUE_EVENT
  | `CONVERTED_TO_DISCUSSION_EVENT
  | `DEMILESTONED_EVENT
  | `DISCONNECTED_EVENT
  | `LABELED_EVENT
  | `LOCKED_EVENT
  | `MARKED_AS_DUPLICATE_EVENT
  | `MENTIONED_EVENT
  | `MILESTONED_EVENT
  | `MOVED_COLUMNS_IN_PROJECT_EVENT
  | `PINNED_EVENT
  | `PROJECT_V2_ITEM_STATUS_CHANGED_EVENT
  | `REFERENCED_EVENT
  | `REMOVED_FROM_PROJECT_EVENT
  | `REMOVED_FROM_PROJECT_V2_EVENT
  | `RENAMED_TITLE_EVENT
  | `REOPENED_EVENT
  | `SUBSCRIBED_EVENT
  | `TRANSFERRED_EVENT
  | `UNASSIGNED_EVENT
  | `UNLABELED_EVENT
  | `UNLOCKED_EVENT
  | `USER_BLOCKED_EVENT
  | `UNMARKED_AS_DUPLICATE_EVENT
  | `UNPINNED_EVENT
  | `UNSUBSCRIBED_EVENT
  | `ISSUE_COMMENT_PINNED_EVENT
  | `ISSUE_COMMENT_UNPINNED_EVENT
  | `ISSUE_TYPE_ADDED_EVENT
  | `ISSUE_TYPE_REMOVED_EVENT
  | `ISSUE_TYPE_CHANGED_EVENT
  | `ISSUE_FIELD_ADDED_EVENT
  | `ISSUE_FIELD_REMOVED_EVENT
  | `ISSUE_FIELD_CHANGED_EVENT
  | `SUB_ISSUE_ADDED_EVENT
  | `SUB_ISSUE_REMOVED_EVENT
  | `PARENT_ISSUE_ADDED_EVENT
  | `PARENT_ISSUE_REMOVED_EVENT
  | `BLOCKED_BY_ADDED_EVENT
  | `BLOCKING_ADDED_EVENT
  | `BLOCKED_BY_REMOVED_EVENT
  | `BLOCKING_REMOVED_EVENT
  | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_timeline_items_item_type.t *)

type pull_request_update_state = [ `OPEN | `CLOSED | `Unknown of string ]
(** @canonical Github_graphql.Pull_request_update_state.t *)

type reaction_content =
  [ `THUMBS_UP
  | `THUMBS_DOWN
  | `LAUGH
  | `HOORAY
  | `CONFUSED
  | `HEART
  | `ROCKET
  | `EYES
  | `Unknown of string ]
(** @canonical Github_graphql.Reaction_content.t *)

type reaction_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Reaction_order_field.t *)

type ref_order_field = [ `TAG_COMMIT_DATE | `ALPHABETICAL | `Unknown of string ]
(** @canonical Github_graphql.Ref_order_field.t *)

type release_order_field = [ `CREATED_AT | `NAME | `Unknown of string ]
(** @canonical Github_graphql.Release_order_field.t *)

type repo_access_audit_entry_visibility =
  [ `INTERNAL | `PRIVATE | `PUBLIC | `Unknown of string ]
(** @canonical Github_graphql.Repo_access_audit_entry_visibility.t *)

type repo_add_member_audit_entry_visibility =
  [ `INTERNAL | `PRIVATE | `PUBLIC | `Unknown of string ]
(** @canonical Github_graphql.Repo_add_member_audit_entry_visibility.t *)

type repo_archived_audit_entry_visibility =
  [ `INTERNAL | `PRIVATE | `PUBLIC | `Unknown of string ]
(** @canonical Github_graphql.Repo_archived_audit_entry_visibility.t *)

type repo_change_merge_setting_audit_entry_merge_type =
  [ `MERGE | `REBASE | `SQUASH | `Unknown of string ]
(** @canonical Github_graphql.Repo_change_merge_setting_audit_entry_merge_type.t *)

type repo_create_audit_entry_visibility =
  [ `INTERNAL | `PRIVATE | `PUBLIC | `Unknown of string ]
(** @canonical Github_graphql.Repo_create_audit_entry_visibility.t *)

type repo_destroy_audit_entry_visibility =
  [ `INTERNAL | `PRIVATE | `PUBLIC | `Unknown of string ]
(** @canonical Github_graphql.Repo_destroy_audit_entry_visibility.t *)

type repo_remove_member_audit_entry_visibility =
  [ `INTERNAL | `PRIVATE | `PUBLIC | `Unknown of string ]
(** @canonical Github_graphql.Repo_remove_member_audit_entry_visibility.t *)

type reported_content_classifiers =
  [ `SPAM
  | `ABUSE
  | `OFF_TOPIC
  | `OUTDATED
  | `DUPLICATE
  | `RESOLVED
  | `LOW_QUALITY
  | `Unknown of string ]
(** @canonical Github_graphql.Reported_content_classifiers.t *)

type repository_affiliation =
  [ `OWNER | `COLLABORATOR | `ORGANIZATION_MEMBER | `Unknown of string ]
(** @canonical Github_graphql.Repository_affiliation.t *)

type repository_contribution_type =
  [ `COMMIT
  | `ISSUE
  | `PULL_REQUEST
  | `REPOSITORY
  | `PULL_REQUEST_REVIEW
  | `Unknown of string ]
(** @canonical Github_graphql.Repository_contribution_type.t *)

type repository_copilot_code_review_effort_setting =
  [ `INHERIT | `LITE | `BALANCED | `MAX | `ADAPTIVE | `Unknown of string ]
(** @canonical Github_graphql.Repository_copilot_code_review_effort_setting.t *)

type repository_custom_property_values_editable_by =
  [ `ORG_ACTORS | `ORG_AND_REPO_ACTORS | `Unknown of string ]
(** @canonical Github_graphql.Repository_custom_property_values_editable_by.t *)

type repository_interaction_limit =
  [ `EXISTING_USERS
  | `CONTRIBUTORS_ONLY
  | `COLLABORATORS_ONLY
  | `NO_LIMIT
  | `Unknown of string ]
(** @canonical Github_graphql.Repository_interaction_limit.t *)

type repository_interaction_limit_expiry =
  [ `ONE_DAY
  | `THREE_DAYS
  | `ONE_WEEK
  | `ONE_MONTH
  | `SIX_MONTHS
  | `Unknown of string ]
(** @canonical Github_graphql.Repository_interaction_limit_expiry.t *)

type repository_interaction_limit_origin =
  [ `REPOSITORY | `ORGANIZATION | `USER | `Unknown of string ]
(** @canonical Github_graphql.Repository_interaction_limit_origin.t *)

type repository_invitation_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Repository_invitation_order_field.t *)

type repository_lock_reason =
  [ `MOVING
  | `BILLING
  | `RENAME
  | `MIGRATING
  | `TRADE_RESTRICTION
  | `TRANSFERRING_OWNERSHIP
  | `Unknown of string ]
(** @canonical Github_graphql.Repository_lock_reason.t *)

type repository_migration_order_direction = [ `ASC | `DESC | `Unknown of string ]
(** @canonical Github_graphql.Repository_migration_order_direction.t *)

type repository_migration_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Repository_migration_order_field.t *)

type repository_order_field =
  [ `CREATED_AT
  | `UPDATED_AT
  | `PUSHED_AT
  | `NAME
  | `STARGAZERS
  | `Unknown of string ]
(** @canonical Github_graphql.Repository_order_field.t *)

type repository_permission =
  [ `ADMIN
  | `MAINTAIN
  | `WRITE
  | `MODERATE
  | `TRIAGE_PLUS
  | `TRIAGE
  | `READ
  | `Unknown of string ]
(** @canonical Github_graphql.Repository_permission.t *)

type repository_privacy = [ `PUBLIC | `PRIVATE | `Unknown of string ]
(** @canonical Github_graphql.Repository_privacy.t *)

type repository_rule_order_field =
  [ `UPDATED_AT | `CREATED_AT | `TYPE | `Unknown of string ]
(** @canonical Github_graphql.Repository_rule_order_field.t *)

type repository_rule_type =
  [ `CREATION
  | `UPDATE
  | `DELETION
  | `REQUIRED_LINEAR_HISTORY
  | `MERGE_QUEUE
  | `REQUIRED_REVIEW_THREAD_RESOLUTION
  | `REQUIRED_DEPLOYMENTS
  | `REQUIRED_SIGNATURES
  | `PULL_REQUEST
  | `REQUIRED_STATUS_CHECKS
  | `REQUIRED_WORKFLOW_STATUS_CHECKS
  | `NON_FAST_FORWARD
  | `AUTHORIZATION
  | `TAG
  | `MERGE_QUEUE_LOCKED_REF
  | `LOCK_BRANCH
  | `MAX_REF_UPDATES
  | `COMMIT_MESSAGE_PATTERN
  | `COMMIT_AUTHOR_EMAIL_PATTERN
  | `COMMITTER_EMAIL_PATTERN
  | `BRANCH_NAME_PATTERN
  | `TAG_NAME_PATTERN
  | `WORKFLOWS
  | `WORKFLOW_UPDATES
  | `CODE_SCANNING
  | `CODE_QUALITY
  | `CODE_COVERAGE
  | `COPILOT_CODE_REVIEW
  | `LICENSE_COMPLIANCE_SCANNING
  | `FILE_PATH_RESTRICTION
  | `MAX_FILE_PATH_LENGTH
  | `FILE_EXTENSION_RESTRICTION
  | `MAX_FILE_SIZE
  | `SECRET_SCANNING
  | `UNKNOWN
  | `Unknown of string ]
(** @canonical Github_graphql.Repository_rule_type.t *)

type repository_ruleset_bypass_actor_bypass_mode =
  [ `ALWAYS | `PULL_REQUEST | `EXEMPT | `Unknown of string ]
(** @canonical Github_graphql.Repository_ruleset_bypass_actor_bypass_mode.t *)

type repository_ruleset_target =
  [ `BRANCH | `TAG | `PUSH | `REPOSITORY | `Unknown of string ]
(** @canonical Github_graphql.Repository_ruleset_target.t *)

type repository_suggested_actor_filter =
  [ `CAN_BE_ASSIGNED | `CAN_BE_AUTHOR | `Unknown of string ]
(** @canonical Github_graphql.Repository_suggested_actor_filter.t *)

type repository_visibility =
  [ `PRIVATE | `PUBLIC | `INTERNAL | `Unknown of string ]
(** @canonical Github_graphql.Repository_visibility.t *)

type repository_vulnerability_alert_dependency_relationship =
  [ `UNKNOWN | `DIRECT | `TRANSITIVE | `INCONCLUSIVE | `Unknown of string ]
(** @canonical Github_graphql.Repository_vulnerability_alert_dependency_relationship.t *)

type repository_vulnerability_alert_dependency_scope =
  [ `RUNTIME | `DEVELOPMENT | `Unknown of string ]
(** @canonical Github_graphql.Repository_vulnerability_alert_dependency_scope.t *)

type repository_vulnerability_alert_state =
  [ `OPEN | `FIXED | `DISMISSED | `AUTO_DISMISSED | `Unknown of string ]
(** @canonical Github_graphql.Repository_vulnerability_alert_state.t *)

type requestable_check_status_state =
  [ `QUEUED
  | `IN_PROGRESS
  | `COMPLETED
  | `WAITING
  | `PENDING
  | `Unknown of string ]
(** @canonical Github_graphql.Requestable_check_status_state.t *)

type role_in_organization =
  [ `OWNER | `DIRECT_MEMBER | `UNAFFILIATED | `Unknown of string ]
(** @canonical Github_graphql.Role_in_organization.t *)

type rule_enforcement = [ `DISABLED | `ACTIVE | `EVALUATE | `Unknown of string ]
(** @canonical Github_graphql.Rule_enforcement.t *)

type saml_digest_algorithm =
  [ `SHA1 | `SHA256 | `SHA384 | `SHA512 | `Unknown of string ]
(** @canonical Github_graphql.Saml_digest_algorithm.t *)

type saml_signature_algorithm =
  [ `RSA_SHA1 | `RSA_SHA256 | `RSA_SHA384 | `RSA_SHA512 | `Unknown of string ]
(** @canonical Github_graphql.Saml_signature_algorithm.t *)

type saved_reply_order_field = [ `UPDATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Saved_reply_order_field.t *)

type search_type =
  [ `ISSUE
  | `ISSUE_ADVANCED
  | `ISSUE_SEMANTIC
  | `ISSUE_HYBRID
  | `REPOSITORY
  | `USER
  | `DISCUSSION
  | `Unknown of string ]
(** @canonical Github_graphql.Search_type.t *)

type security_advisory_classification =
  [ `GENERAL | `MALWARE | `Unknown of string ]
(** @canonical Github_graphql.Security_advisory_classification.t *)

type security_advisory_ecosystem =
  [ `COMPOSER
  | `ERLANG
  | `ACTIONS
  | `GO
  | `MAVEN
  | `NPM
  | `NUGET
  | `PIP
  | `PUB
  | `RUBYGEMS
  | `RUST
  | `SWIFT
  | `Unknown of string ]
(** @canonical Github_graphql.Security_advisory_ecosystem.t *)

type security_advisory_identifier_type = [ `CVE | `GHSA | `Unknown of string ]
(** @canonical Github_graphql.Security_advisory_identifier_type.t *)

type security_advisory_order_field =
  [ `PUBLISHED_AT
  | `UPDATED_AT
  | `EPSS_PERCENTAGE
  | `EPSS_PERCENTILE
  | `Unknown of string ]
(** @canonical Github_graphql.Security_advisory_order_field.t *)

type security_advisory_severity =
  [ `LOW | `MODERATE | `HIGH | `CRITICAL | `UNKNOWN | `Unknown of string ]
(** @canonical Github_graphql.Security_advisory_severity.t *)

type security_vulnerability_order_field = [ `UPDATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Security_vulnerability_order_field.t *)

type social_account_provider =
  [ `GENERIC
  | `FACEBOOK
  | `HOMETOWN
  | `INSTAGRAM
  | `LINKEDIN
  | `MASTODON
  | `REDDIT
  | `THREADS
  | `TWITCH
  | `TWITTER
  | `YOUTUBE
  | `BLUESKY
  | `NPM
  | `Unknown of string ]
(** @canonical Github_graphql.Social_account_provider.t *)

type sponsor_and_lifetime_value_order_field =
  [ `SPONSOR_LOGIN | `SPONSOR_RELEVANCE | `LIFETIME_VALUE | `Unknown of string ]
(** @canonical Github_graphql.Sponsor_and_lifetime_value_order_field.t *)

type sponsor_order_field = [ `LOGIN | `RELEVANCE | `Unknown of string ]
(** @canonical Github_graphql.Sponsor_order_field.t *)

type sponsorable_order_field = [ `LOGIN | `Unknown of string ]
(** @canonical Github_graphql.Sponsorable_order_field.t *)

type sponsors_activity_action =
  [ `NEW_SPONSORSHIP
  | `CANCELLED_SPONSORSHIP
  | `TIER_CHANGE
  | `REFUND
  | `PENDING_CHANGE
  | `SPONSOR_MATCH_DISABLED
  | `Unknown of string ]
(** @canonical Github_graphql.Sponsors_activity_action.t *)

type sponsors_activity_order_field = [ `TIMESTAMP | `Unknown of string ]
(** @canonical Github_graphql.Sponsors_activity_order_field.t *)

type sponsors_activity_period =
  [ `DAY | `WEEK | `MONTH | `ALL | `Unknown of string ]
(** @canonical Github_graphql.Sponsors_activity_period.t *)

type sponsors_country_or_region_code =
  [ `AF
  | `AX
  | `AL
  | `DZ
  | `AS
  | `AD
  | `AO
  | `AI
  | `AQ
  | `AG
  | `AR
  | `AM
  | `AW
  | `AU
  | `AT
  | `AZ
  | `BS
  | `BH
  | `BD
  | `BB
  | `BY
  | `BE
  | `BZ
  | `BJ
  | `BM
  | `BT
  | `BO
  | `BQ
  | `BA
  | `BW
  | `BV
  | `BR
  | `IO
  | `BN
  | `BG
  | `BF
  | `BI
  | `KH
  | `CM
  | `CA
  | `CV
  | `KY
  | `CF
  | `TD
  | `CL
  | `CN
  | `CX
  | `CC
  | `CO
  | `KM
  | `CG
  | `CD
  | `CK
  | `CR
  | `CI
  | `HR
  | `CW
  | `CY
  | `CZ
  | `DK
  | `DJ
  | `DM
  | `DO
  | `EC
  | `EG
  | `SV
  | `GQ
  | `ER
  | `EE
  | `ET
  | `FK
  | `FO
  | `FJ
  | `FI
  | `FR
  | `GF
  | `PF
  | `TF
  | `GA
  | `GM
  | `GE
  | `DE
  | `GH
  | `GI
  | `GR
  | `GL
  | `GD
  | `GP
  | `GU
  | `GT
  | `GG
  | `GN
  | `GW
  | `GY
  | `HT
  | `HM
  | `HN
  | `HK
  | `HU
  | `IS
  | `IN
  | `ID
  | `IR
  | `IQ
  | `IE
  | `IM
  | `IL
  | `IT
  | `JM
  | `JP
  | `JE
  | `JO
  | `KZ
  | `KE
  | `KI
  | `KR
  | `KW
  | `KG
  | `LA
  | `LV
  | `LB
  | `LS
  | `LR
  | `LY
  | `LI
  | `LT
  | `LU
  | `MO
  | `MK
  | `MG
  | `MW
  | `MY
  | `MV
  | `ML
  | `MT
  | `MH
  | `MQ
  | `MR
  | `MU
  | `YT
  | `MX
  | `FM
  | `MD
  | `MC
  | `MN
  | `ME
  | `MS
  | `MA
  | `MZ
  | `MM
  | `NA
  | `NR
  | `NP
  | `NL
  | `NC
  | `NZ
  | `NI
  | `NE
  | `NG
  | `NU
  | `NF
  | `MP
  | `NO
  | `OM
  | `PK
  | `PW
  | `PS
  | `PA
  | `PG
  | `PY
  | `PE
  | `PH
  | `PN
  | `PL
  | `PT
  | `PR
  | `QA
  | `RE
  | `RO
  | `RU
  | `RW
  | `BL
  | `SH
  | `KN
  | `LC
  | `MF
  | `PM
  | `VC
  | `WS
  | `SM
  | `ST
  | `SA
  | `SN
  | `RS
  | `SC
  | `SL
  | `SG
  | `SX
  | `SK
  | `SI
  | `SB
  | `SO
  | `ZA
  | `GS
  | `SS
  | `ES
  | `LK
  | `SD
  | `SR
  | `SJ
  | `SZ
  | `SE
  | `CH
  | `SY
  | `TW
  | `TJ
  | `TZ
  | `TH
  | `TL
  | `TG
  | `TK
  | `TO
  | `TT
  | `TN
  | `TR
  | `TM
  | `TC
  | `TV
  | `UG
  | `UA
  | `AE
  | `GB
  | `UM
  | `US
  | `UY
  | `UZ
  | `VU
  | `VA
  | `VE
  | `VN
  | `VG
  | `VI
  | `WF
  | `EH
  | `YE
  | `ZM
  | `ZW
  | `Unknown of string ]
(** @canonical Github_graphql.Sponsors_country_or_region_code.t *)

type sponsors_goal_kind =
  [ `TOTAL_SPONSORS_COUNT | `MONTHLY_SPONSORSHIP_AMOUNT | `Unknown of string ]
(** @canonical Github_graphql.Sponsors_goal_kind.t *)

type sponsors_listing_featured_item_featureable_type =
  [ `REPOSITORY | `USER | `Unknown of string ]
(** @canonical Github_graphql.Sponsors_listing_featured_item_featureable_type.t *)

type sponsors_tier_order_field =
  [ `CREATED_AT | `MONTHLY_PRICE_IN_CENTS | `Unknown of string ]
(** @canonical Github_graphql.Sponsors_tier_order_field.t *)

type sponsorship_newsletter_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Sponsorship_newsletter_order_field.t *)

type sponsorship_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Sponsorship_order_field.t *)

type sponsorship_payment_source = [ `GITHUB | `PATREON | `Unknown of string ]
(** @canonical Github_graphql.Sponsorship_payment_source.t *)

type sponsorship_privacy = [ `PUBLIC | `PRIVATE | `Unknown of string ]
(** @canonical Github_graphql.Sponsorship_privacy.t *)

type squash_merge_commit_message =
  [ `PR_BODY | `COMMIT_MESSAGES | `BLANK | `Unknown of string ]
(** @canonical Github_graphql.Squash_merge_commit_message.t *)

type squash_merge_commit_title =
  [ `PR_TITLE | `COMMIT_OR_PR_TITLE | `Unknown of string ]
(** @canonical Github_graphql.Squash_merge_commit_title.t *)

type star_order_field = [ `STARRED_AT | `Unknown of string ]
(** @canonical Github_graphql.Star_order_field.t *)

type status_state =
  [ `EXPECTED | `ERROR | `FAILURE | `PENDING | `SUCCESS | `Unknown of string ]
(** @canonical Github_graphql.Status_state.t *)

type subscription_state =
  [ `UNSUBSCRIBED | `SUBSCRIBED | `IGNORED | `Unknown of string ]
(** @canonical Github_graphql.Subscription_state.t *)

type team_member_order_field = [ `LOGIN | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Team_member_order_field.t *)

type team_member_role = [ `MAINTAINER | `MEMBER | `Unknown of string ]
(** @canonical Github_graphql.Team_member_role.t *)

type team_membership_type =
  [ `IMMEDIATE | `CHILD_TEAM | `ALL | `Unknown of string ]
(** @canonical Github_graphql.Team_membership_type.t *)

type team_notification_setting =
  [ `NOTIFICATIONS_ENABLED | `NOTIFICATIONS_DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Team_notification_setting.t *)

type team_order_field = [ `NAME | `Unknown of string ]
(** @canonical Github_graphql.Team_order_field.t *)

type team_privacy = [ `SECRET | `VISIBLE | `Unknown of string ]
(** @canonical Github_graphql.Team_privacy.t *)

type team_repository_order_field =
  [ `CREATED_AT
  | `UPDATED_AT
  | `PUSHED_AT
  | `NAME
  | `PERMISSION
  | `STARGAZERS
  | `Unknown of string ]
(** @canonical Github_graphql.Team_repository_order_field.t *)

type team_review_assignment_algorithm =
  [ `ROUND_ROBIN | `LOAD_BALANCE | `Unknown of string ]
(** @canonical Github_graphql.Team_review_assignment_algorithm.t *)

type team_role = [ `ADMIN | `MEMBER | `Unknown of string ]
(** @canonical Github_graphql.Team_role.t *)

type thread_subscription_form_action =
  [ `NONE | `SUBSCRIBE | `UNSUBSCRIBE | `Unknown of string ]
(** @canonical Github_graphql.Thread_subscription_form_action.t *)

type thread_subscription_state =
  [ `UNAVAILABLE
  | `DISABLED
  | `IGNORING_LIST
  | `SUBSCRIBED_TO_THREAD_EVENTS
  | `IGNORING_THREAD
  | `SUBSCRIBED_TO_LIST
  | `SUBSCRIBED_TO_THREAD_TYPE
  | `SUBSCRIBED_TO_THREAD
  | `NONE
  | `Unknown of string ]
(** @canonical Github_graphql.Thread_subscription_state.t *)

type topic_suggestion_decline_reason =
  [ `NOT_RELEVANT
  | `TOO_SPECIFIC
  | `PERSONAL_PREFERENCE
  | `TOO_GENERAL
  | `Unknown of string ]
(** @canonical Github_graphql.Topic_suggestion_decline_reason.t *)

type tracked_issue_states = [ `OPEN | `CLOSED | `Unknown of string ]
(** @canonical Github_graphql.Tracked_issue_states.t *)

type two_factor_credential_security_type =
  [ `SECURE | `INSECURE | `DISABLED | `Unknown of string ]
(** @canonical Github_graphql.Two_factor_credential_security_type.t *)

type user_block_duration =
  [ `ONE_DAY
  | `THREE_DAYS
  | `ONE_WEEK
  | `ONE_MONTH
  | `PERMANENT
  | `Unknown of string ]
(** @canonical Github_graphql.User_block_duration.t *)

type user_status_order_field = [ `UPDATED_AT | `Unknown of string ]
(** @canonical Github_graphql.User_status_order_field.t *)

type user_view_type = [ `PUBLIC | `PRIVATE | `Unknown of string ]
(** @canonical Github_graphql.User_view_type.t *)

type verifiable_domain_order_field =
  [ `DOMAIN | `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Verifiable_domain_order_field.t *)

type workflow_run_order_field = [ `CREATED_AT | `Unknown of string ]
(** @canonical Github_graphql.Workflow_run_order_field.t *)

type workflow_state =
  [ `ACTIVE
  | `DELETED
  | `DISABLED_FORK
  | `DISABLED_INACTIVITY
  | `DISABLED_MANUALLY
  | `Unknown of string ]
(** @canonical Github_graphql.Workflow_state.t *)

(* Custom scalars. *)

(** @canonical Github_graphql.Base64_string.t *)
type base64_string = Base64_string of string [@@unboxed]

(** @canonical Github_graphql.Git_object_id.t *)
type git_object_id = Git_object_id of string [@@unboxed]

(** @canonical Github_graphql.Git_refname.t *)
type git_refname = Git_refname of string [@@unboxed]

(** @canonical Github_graphql.Git_ssh_remote.t *)
type git_ssh_remote = Git_ssh_remote of string [@@unboxed]

(** @canonical Github_graphql.Html.t *)
type html = Html of string [@@unboxed]

(** @canonical Github_graphql.Uri.t *)
type uri = Uri of string [@@unboxed]

(** @canonical Github_graphql.X509_certificate.t *)
type x509_certificate = X509_certificate of string [@@unboxed]

(* Input objects. *)

type abort_queued_migrations_input =
  [ `AbortQueuedMigrationsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Abort_queued_migrations_input.t *)

type abort_repository_migration_input =
  [ `AbortRepositoryMigrationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Abort_repository_migration_input.t *)

type accept_enterprise_administrator_invitation_input =
  [ `AcceptEnterpriseAdministratorInvitationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Accept_enterprise_administrator_invitation_input.t *)

type accept_enterprise_member_invitation_input =
  [ `AcceptEnterpriseMemberInvitationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Accept_enterprise_member_invitation_input.t *)

type accept_topic_suggestion_input =
  [ `AcceptTopicSuggestionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Accept_topic_suggestion_input.t *)

type access_user_namespace_repository_input =
  [ `AccessUserNamespaceRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Access_user_namespace_repository_input.t *)

type add_assignees_to_assignable_input =
  [ `AddAssigneesToAssignableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_assignees_to_assignable_input.t *)

type add_blocked_by_input = [ `AddBlockedByInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_blocked_by_input.t *)

type add_close_issue_references_input =
  [ `AddCloseIssueReferencesInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_close_issue_references_input.t *)

type add_comment_input = [ `AddCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_comment_input.t *)

type add_discussion_comment_input =
  [ `AddDiscussionCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_discussion_comment_input.t *)

type add_discussion_poll_vote_input =
  [ `AddDiscussionPollVoteInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_discussion_poll_vote_input.t *)

type add_enterprise_organization_member_input =
  [ `AddEnterpriseOrganizationMemberInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_enterprise_organization_member_input.t *)

type add_enterprise_support_entitlement_input =
  [ `AddEnterpriseSupportEntitlementInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_enterprise_support_entitlement_input.t *)

type add_labels_to_labelable_input =
  [ `AddLabelsToLabelableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_labels_to_labelable_input.t *)

type add_project_card_input = [ `AddProjectCardInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_project_card_input.t *)

type add_project_column_input =
  [ `AddProjectColumnInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_project_column_input.t *)

type add_project_v2_draft_issue_input =
  [ `AddProjectV2DraftIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_project_v2_draft_issue_input.t *)

type add_project_v2_item_by_id_input =
  [ `AddProjectV2ItemByIdInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_project_v2_item_by_id_input.t *)

type add_pull_request_creation_cap_bypass_users_input =
  [ `AddPullRequestCreationCapBypassUsersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_pull_request_creation_cap_bypass_users_input.t *)

type add_pull_request_review_comment_input =
  [ `AddPullRequestReviewCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_pull_request_review_comment_input.t *)

type add_pull_request_review_input =
  [ `AddPullRequestReviewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_pull_request_review_input.t *)

type add_pull_request_review_thread_input =
  [ `AddPullRequestReviewThreadInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_pull_request_review_thread_input.t *)

type add_pull_request_review_thread_reply_input =
  [ `AddPullRequestReviewThreadReplyInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_pull_request_review_thread_reply_input.t *)

type add_reaction_input = [ `AddReactionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_reaction_input.t *)

type add_relates_to_input = [ `AddRelatesToInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_relates_to_input.t *)

type add_star_input = [ `AddStarInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_star_input.t *)

type add_sub_issue_input = [ `AddSubIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_sub_issue_input.t *)

type add_upvote_input = [ `AddUpvoteInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_upvote_input.t *)

type add_verifiable_domain_input =
  [ `AddVerifiableDomainInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Add_verifiable_domain_input.t *)

type agent_assignment_input = [ `AgentAssignmentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Agent_assignment_input.t *)

type apply_pending_issue_suggestions_input =
  [ `ApplyPendingIssueSuggestionsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Apply_pending_issue_suggestions_input.t *)

type approve_deployments_input =
  [ `ApproveDeploymentsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Approve_deployments_input.t *)

type approve_verifiable_domain_input =
  [ `ApproveVerifiableDomainInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Approve_verifiable_domain_input.t *)

type archive_project_v2_item_input =
  [ `ArchiveProjectV2ItemInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Archive_project_v2_item_input.t *)

type archive_pull_request_input =
  [ `ArchivePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Archive_pull_request_input.t *)

type archive_repository_input =
  [ `ArchiveRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Archive_repository_input.t *)

type assignee_update_input = [ `AssigneeUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Assignee_update_input.t *)

type audit_log_order = [ `AuditLogOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Audit_log_order.t *)

type branch_name_pattern_parameters_input =
  [ `BranchNamePatternParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Branch_name_pattern_parameters_input.t *)

type bulk_sponsorship = [ `BulkSponsorship ] Graphql_select.Input.t
(** @canonical Github_graphql.Bulk_sponsorship.t *)

type cancel_enterprise_admin_invitation_input =
  [ `CancelEnterpriseAdminInvitationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Cancel_enterprise_admin_invitation_input.t *)

type cancel_enterprise_member_invitation_input =
  [ `CancelEnterpriseMemberInvitationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Cancel_enterprise_member_invitation_input.t *)

type cancel_sponsorship_input =
  [ `CancelSponsorshipInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Cancel_sponsorship_input.t *)

type change_user_status_input =
  [ `ChangeUserStatusInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Change_user_status_input.t *)

type check_annotation_data = [ `CheckAnnotationData ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_annotation_data.t *)

type check_annotation_range = [ `CheckAnnotationRange ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_annotation_range.t *)

type check_run_action = [ `CheckRunAction ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_run_action.t *)

type check_run_filter = [ `CheckRunFilter ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_run_filter.t *)

type check_run_output = [ `CheckRunOutput ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_run_output.t *)

type check_run_output_image = [ `CheckRunOutputImage ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_run_output_image.t *)

type check_suite_auto_trigger_preference =
  [ `CheckSuiteAutoTriggerPreference ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_suite_auto_trigger_preference.t *)

type check_suite_filter = [ `CheckSuiteFilter ] Graphql_select.Input.t
(** @canonical Github_graphql.Check_suite_filter.t *)

type clear_labels_from_labelable_input =
  [ `ClearLabelsFromLabelableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Clear_labels_from_labelable_input.t *)

type clear_project_v2_item_field_value_input =
  [ `ClearProjectV2ItemFieldValueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Clear_project_v2_item_field_value_input.t *)

type clone_project_input = [ `CloneProjectInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Clone_project_input.t *)

type clone_template_repository_input =
  [ `CloneTemplateRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Clone_template_repository_input.t *)

type close_discussion_input = [ `CloseDiscussionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Close_discussion_input.t *)

type close_issue_input = [ `CloseIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Close_issue_input.t *)

type close_pull_request_input =
  [ `ClosePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Close_pull_request_input.t *)

type code_coverage_parameters_input =
  [ `CodeCoverageParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Code_coverage_parameters_input.t *)

type code_quality_parameters_input =
  [ `CodeQualityParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Code_quality_parameters_input.t *)

type code_scanning_parameters_input =
  [ `CodeScanningParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Code_scanning_parameters_input.t *)

type code_scanning_tool_input =
  [ `CodeScanningToolInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Code_scanning_tool_input.t *)

type commit_author = [ `CommitAuthor ] Graphql_select.Input.t
(** @canonical Github_graphql.Commit_author.t *)

type commit_author_email_pattern_parameters_input =
  [ `CommitAuthorEmailPatternParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Commit_author_email_pattern_parameters_input.t *)

type commit_contribution_order =
  [ `CommitContributionOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Commit_contribution_order.t *)

type commit_message = [ `CommitMessage ] Graphql_select.Input.t
(** @canonical Github_graphql.Commit_message.t *)

type commit_message_pattern_parameters_input =
  [ `CommitMessagePatternParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Commit_message_pattern_parameters_input.t *)

type committable_branch = [ `CommittableBranch ] Graphql_select.Input.t
(** @canonical Github_graphql.Committable_branch.t *)

type committer_email_pattern_parameters_input =
  [ `CommitterEmailPatternParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Committer_email_pattern_parameters_input.t *)

type contribution_order = [ `ContributionOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Contribution_order.t *)

type convert_project_card_note_to_issue_input =
  [ `ConvertProjectCardNoteToIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Convert_project_card_note_to_issue_input.t *)

type convert_project_v2_draft_issue_item_to_issue_input =
  [ `ConvertProjectV2DraftIssueItemToIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Convert_project_v2_draft_issue_item_to_issue_input.t *)

type convert_pull_request_to_draft_input =
  [ `ConvertPullRequestToDraftInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Convert_pull_request_to_draft_input.t *)

type copilot_code_review_parameters_input =
  [ `CopilotCodeReviewParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Copilot_code_review_parameters_input.t *)

type copy_project_v2_input = [ `CopyProjectV2Input ] Graphql_select.Input.t
(** @canonical Github_graphql.Copy_project_v2_input.t *)

type create_attribution_invitation_input =
  [ `CreateAttributionInvitationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_attribution_invitation_input.t *)

type create_branch_protection_rule_input =
  [ `CreateBranchProtectionRuleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_branch_protection_rule_input.t *)

type create_check_run_input = [ `CreateCheckRunInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_check_run_input.t *)

type create_check_suite_input =
  [ `CreateCheckSuiteInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_check_suite_input.t *)

type create_commit_on_branch_input =
  [ `CreateCommitOnBranchInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_commit_on_branch_input.t *)

type create_deployment_input = [ `CreateDeploymentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_deployment_input.t *)

type create_deployment_status_input =
  [ `CreateDeploymentStatusInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_deployment_status_input.t *)

type create_discussion_input = [ `CreateDiscussionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_discussion_input.t *)

type create_enterprise_organization_input =
  [ `CreateEnterpriseOrganizationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_enterprise_organization_input.t *)

type create_environment_input =
  [ `CreateEnvironmentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_environment_input.t *)

type create_ip_allow_list_entry_input =
  [ `CreateIpAllowListEntryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_ip_allow_list_entry_input.t *)

type create_issue_field_input =
  [ `CreateIssueFieldInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_issue_field_input.t *)

type create_issue_field_value_input =
  [ `CreateIssueFieldValueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_issue_field_value_input.t *)

type create_issue_input = [ `CreateIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_issue_input.t *)

type create_issue_type_input = [ `CreateIssueTypeInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_issue_type_input.t *)

type create_label_input = [ `CreateLabelInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_label_input.t *)

type create_linked_branch_input =
  [ `CreateLinkedBranchInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_linked_branch_input.t *)

type create_migration_source_input =
  [ `CreateMigrationSourceInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_migration_source_input.t *)

type create_project_input = [ `CreateProjectInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_project_input.t *)

type create_project_v2_field_input =
  [ `CreateProjectV2FieldInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_project_v2_field_input.t *)

type create_project_v2_input = [ `CreateProjectV2Input ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_project_v2_input.t *)

type create_project_v2_issue_field_input =
  [ `CreateProjectV2IssueFieldInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_project_v2_issue_field_input.t *)

type create_project_v2_status_update_input =
  [ `CreateProjectV2StatusUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_project_v2_status_update_input.t *)

type create_project_v2_view_input =
  [ `CreateProjectV2ViewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_project_v2_view_input.t *)

type create_pull_request_input =
  [ `CreatePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_pull_request_input.t *)

type create_ref_input = [ `CreateRefInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_ref_input.t *)

type create_repository_custom_property_input =
  [ `CreateRepositoryCustomPropertyInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_repository_custom_property_input.t *)

type create_repository_input = [ `CreateRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_repository_input.t *)

type create_repository_ruleset_input =
  [ `CreateRepositoryRulesetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_repository_ruleset_input.t *)

type create_sponsors_listing_input =
  [ `CreateSponsorsListingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_sponsors_listing_input.t *)

type create_sponsors_tier_input =
  [ `CreateSponsorsTierInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_sponsors_tier_input.t *)

type create_sponsorship_input =
  [ `CreateSponsorshipInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_sponsorship_input.t *)

type create_sponsorships_input =
  [ `CreateSponsorshipsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_sponsorships_input.t *)

type create_user_list_input = [ `CreateUserListInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Create_user_list_input.t *)

type custom_property_value_input =
  [ `CustomPropertyValueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Custom_property_value_input.t *)

type decline_topic_suggestion_input =
  [ `DeclineTopicSuggestionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Decline_topic_suggestion_input.t *)

type delete_branch_protection_rule_input =
  [ `DeleteBranchProtectionRuleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_branch_protection_rule_input.t *)

type delete_deployment_input = [ `DeleteDeploymentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_deployment_input.t *)

type delete_discussion_comment_input =
  [ `DeleteDiscussionCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_discussion_comment_input.t *)

type delete_discussion_input = [ `DeleteDiscussionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_discussion_input.t *)

type delete_environment_input =
  [ `DeleteEnvironmentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_environment_input.t *)

type delete_ip_allow_list_entry_input =
  [ `DeleteIpAllowListEntryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_ip_allow_list_entry_input.t *)

type delete_issue_comment_input =
  [ `DeleteIssueCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_issue_comment_input.t *)

type delete_issue_field_input =
  [ `DeleteIssueFieldInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_issue_field_input.t *)

type delete_issue_field_value_input =
  [ `DeleteIssueFieldValueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_issue_field_value_input.t *)

type delete_issue_input = [ `DeleteIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_issue_input.t *)

type delete_issue_type_input = [ `DeleteIssueTypeInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_issue_type_input.t *)

type delete_label_input = [ `DeleteLabelInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_label_input.t *)

type delete_linked_branch_input =
  [ `DeleteLinkedBranchInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_linked_branch_input.t *)

type delete_package_version_input =
  [ `DeletePackageVersionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_package_version_input.t *)

type delete_project_card_input =
  [ `DeleteProjectCardInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_card_input.t *)

type delete_project_column_input =
  [ `DeleteProjectColumnInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_column_input.t *)

type delete_project_input = [ `DeleteProjectInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_input.t *)

type delete_project_v2_field_input =
  [ `DeleteProjectV2FieldInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_v2_field_input.t *)

type delete_project_v2_input = [ `DeleteProjectV2Input ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_v2_input.t *)

type delete_project_v2_item_input =
  [ `DeleteProjectV2ItemInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_v2_item_input.t *)

type delete_project_v2_status_update_input =
  [ `DeleteProjectV2StatusUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_v2_status_update_input.t *)

type delete_project_v2_view_input =
  [ `DeleteProjectV2ViewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_v2_view_input.t *)

type delete_project_v2_workflow_input =
  [ `DeleteProjectV2WorkflowInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_project_v2_workflow_input.t *)

type delete_pull_request_review_comment_input =
  [ `DeletePullRequestReviewCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_pull_request_review_comment_input.t *)

type delete_pull_request_review_input =
  [ `DeletePullRequestReviewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_pull_request_review_input.t *)

type delete_ref_input = [ `DeleteRefInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_ref_input.t *)

type delete_repository_custom_property_input =
  [ `DeleteRepositoryCustomPropertyInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_repository_custom_property_input.t *)

type delete_repository_ruleset_input =
  [ `DeleteRepositoryRulesetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_repository_ruleset_input.t *)

type delete_user_list_input = [ `DeleteUserListInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_user_list_input.t *)

type delete_verifiable_domain_input =
  [ `DeleteVerifiableDomainInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Delete_verifiable_domain_input.t *)

type deployment_order = [ `DeploymentOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Deployment_order.t *)

type dequeue_pull_request_input =
  [ `DequeuePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Dequeue_pull_request_input.t *)

type disable_pull_request_auto_merge_input =
  [ `DisablePullRequestAutoMergeInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Disable_pull_request_auto_merge_input.t *)

type discussion_order = [ `DiscussionOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Discussion_order.t *)

type discussion_poll_option_order =
  [ `DiscussionPollOptionOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Discussion_poll_option_order.t *)

type dismiss_pull_request_review_input =
  [ `DismissPullRequestReviewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Dismiss_pull_request_review_input.t *)

type dismiss_repository_vulnerability_alert_input =
  [ `DismissRepositoryVulnerabilityAlertInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Dismiss_repository_vulnerability_alert_input.t *)

type dismissal_restriction_input =
  [ `DismissalRestrictionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Dismissal_restriction_input.t *)

type draft_pull_request_review_comment =
  [ `DraftPullRequestReviewComment ] Graphql_select.Input.t
(** @canonical Github_graphql.Draft_pull_request_review_comment.t *)

type draft_pull_request_review_thread =
  [ `DraftPullRequestReviewThread ] Graphql_select.Input.t
(** @canonical Github_graphql.Draft_pull_request_review_thread.t *)

type enable_pull_request_auto_merge_input =
  [ `EnablePullRequestAutoMergeInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Enable_pull_request_auto_merge_input.t *)

type enqueue_pull_request_input =
  [ `EnqueuePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Enqueue_pull_request_input.t *)

type enterprise_administrator_invitation_order =
  [ `EnterpriseAdministratorInvitationOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_administrator_invitation_order.t *)

type enterprise_member_invitation_order =
  [ `EnterpriseMemberInvitationOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_member_invitation_order.t *)

type enterprise_member_order = [ `EnterpriseMemberOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_member_order.t *)

type enterprise_order = [ `EnterpriseOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_order.t *)

type enterprise_server_installation_order =
  [ `EnterpriseServerInstallationOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_server_installation_order.t *)

type enterprise_server_user_account_email_order =
  [ `EnterpriseServerUserAccountEmailOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_server_user_account_email_order.t *)

type enterprise_server_user_account_order =
  [ `EnterpriseServerUserAccountOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_server_user_account_order.t *)

type enterprise_server_user_accounts_upload_order =
  [ `EnterpriseServerUserAccountsUploadOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_server_user_accounts_upload_order.t *)

type enterprise_team_member_order =
  [ `EnterpriseTeamMemberOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_team_member_order.t *)

type enterprise_team_order = [ `EnterpriseTeamOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_team_order.t *)

type enterprise_team_organization_order =
  [ `EnterpriseTeamOrganizationOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Enterprise_team_organization_order.t *)

type environments = [ `Environments ] Graphql_select.Input.t
(** @canonical Github_graphql.Environments.t *)

type file_addition = [ `FileAddition ] Graphql_select.Input.t
(** @canonical Github_graphql.File_addition.t *)

type file_changes = [ `FileChanges ] Graphql_select.Input.t
(** @canonical Github_graphql.File_changes.t *)

type file_deletion = [ `FileDeletion ] Graphql_select.Input.t
(** @canonical Github_graphql.File_deletion.t *)

type file_extension_restriction_parameters_input =
  [ `FileExtensionRestrictionParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.File_extension_restriction_parameters_input.t *)

type file_path_restriction_parameters_input =
  [ `FilePathRestrictionParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.File_path_restriction_parameters_input.t *)

type follow_organization_input =
  [ `FollowOrganizationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Follow_organization_input.t *)

type follow_user_input = [ `FollowUserInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Follow_user_input.t *)

type gist_order = [ `GistOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Gist_order.t *)

type grant_enterprise_organizations_migrator_role_input =
  [ `GrantEnterpriseOrganizationsMigratorRoleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Grant_enterprise_organizations_migrator_role_input.t *)

type grant_migrator_role_input =
  [ `GrantMigratorRoleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Grant_migrator_role_input.t *)

type import_project_input = [ `ImportProjectInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Import_project_input.t *)

type invite_enterprise_admin_input =
  [ `InviteEnterpriseAdminInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Invite_enterprise_admin_input.t *)

type invite_enterprise_member_input =
  [ `InviteEnterpriseMemberInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Invite_enterprise_member_input.t *)

type ip_allow_list_entry_order =
  [ `IpAllowListEntryOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Ip_allow_list_entry_order.t *)

type issue_comment_order = [ `IssueCommentOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_comment_order.t *)

type issue_dependency_order = [ `IssueDependencyOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_dependency_order.t *)

type issue_field_create_or_update_input =
  [ `IssueFieldCreateOrUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_field_create_or_update_input.t *)

type issue_field_order = [ `IssueFieldOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_field_order.t *)

type issue_field_single_select_option_input =
  [ `IssueFieldSingleSelectOptionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_field_single_select_option_input.t *)

type issue_field_update_input =
  [ `IssueFieldUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_field_update_input.t *)

type issue_field_value_filter =
  [ `IssueFieldValueFilter ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_field_value_filter.t *)

type issue_filters = [ `IssueFilters ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_filters.t *)

type issue_order = [ `IssueOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_order.t *)

type issue_relates_to_order = [ `IssueRelatesToOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_relates_to_order.t *)

type issue_state_update_input =
  [ `IssueStateUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_state_update_input.t *)

type issue_type_order = [ `IssueTypeOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_type_order.t *)

type issue_type_update_input = [ `IssueTypeUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Issue_type_update_input.t *)

type label_order = [ `LabelOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Label_order.t *)

type label_update_input = [ `LabelUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Label_update_input.t *)

type language_order = [ `LanguageOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Language_order.t *)

type link_project_v2_to_repository_input =
  [ `LinkProjectV2ToRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Link_project_v2_to_repository_input.t *)

type link_project_v2_to_team_input =
  [ `LinkProjectV2ToTeamInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Link_project_v2_to_team_input.t *)

type link_repository_to_project_input =
  [ `LinkRepositoryToProjectInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Link_repository_to_project_input.t *)

type lock_lockable_input = [ `LockLockableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Lock_lockable_input.t *)

type mannequin_order = [ `MannequinOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Mannequin_order.t *)

type mark_discussion_comment_as_answer_input =
  [ `MarkDiscussionCommentAsAnswerInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Mark_discussion_comment_as_answer_input.t *)

type mark_file_as_viewed_input =
  [ `MarkFileAsViewedInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Mark_file_as_viewed_input.t *)

type mark_project_v2_as_template_input =
  [ `MarkProjectV2AsTemplateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Mark_project_v2_as_template_input.t *)

type mark_pull_request_ready_for_review_input =
  [ `MarkPullRequestReadyForReviewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Mark_pull_request_ready_for_review_input.t *)

type max_file_path_length_parameters_input =
  [ `MaxFilePathLengthParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Max_file_path_length_parameters_input.t *)

type max_file_size_parameters_input =
  [ `MaxFileSizeParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Max_file_size_parameters_input.t *)

type merge_branch_input = [ `MergeBranchInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Merge_branch_input.t *)

type merge_pull_request_input =
  [ `MergePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Merge_pull_request_input.t *)

type merge_queue_parameters_input =
  [ `MergeQueueParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Merge_queue_parameters_input.t *)

type milestone_order = [ `MilestoneOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Milestone_order.t *)

type minimize_comment_input = [ `MinimizeCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Minimize_comment_input.t *)

type move_project_card_input = [ `MoveProjectCardInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Move_project_card_input.t *)

type move_project_column_input =
  [ `MoveProjectColumnInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Move_project_column_input.t *)

type org_enterprise_owner_order =
  [ `OrgEnterpriseOwnerOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Org_enterprise_owner_order.t *)

type organization_order = [ `OrganizationOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Organization_order.t *)

type organization_property_condition_target_input =
  [ `OrganizationPropertyConditionTargetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Organization_property_condition_target_input.t *)

type organization_property_target_definition_input =
  [ `OrganizationPropertyTargetDefinitionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Organization_property_target_definition_input.t *)

type package_file_order = [ `PackageFileOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Package_file_order.t *)

type package_order = [ `PackageOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Package_order.t *)

type package_version_order = [ `PackageVersionOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Package_version_order.t *)

type pending_issue_suggestion_ref =
  [ `PendingIssueSuggestionRef ] Graphql_select.Input.t
(** @canonical Github_graphql.Pending_issue_suggestion_ref.t *)

type pin_environment_input = [ `PinEnvironmentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Pin_environment_input.t *)

type pin_issue_comment_input = [ `PinIssueCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Pin_issue_comment_input.t *)

type pin_issue_input = [ `PinIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Pin_issue_input.t *)

type pinned_environment_order =
  [ `PinnedEnvironmentOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Pinned_environment_order.t *)

type pinned_issue_field_order =
  [ `PinnedIssueFieldOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Pinned_issue_field_order.t *)

type project_card_import = [ `ProjectCardImport ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_card_import.t *)

type project_column_import = [ `ProjectColumnImport ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_column_import.t *)

type project_order = [ `ProjectOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_order.t *)

type project_v2_collaborator = [ `ProjectV2Collaborator ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_collaborator.t *)

type project_v2_field_order = [ `ProjectV2FieldOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_field_order.t *)

type project_v2_field_value = [ `ProjectV2FieldValue ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_field_value.t *)

type project_v2_filters = [ `ProjectV2Filters ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_filters.t *)

type project_v2_item_field_value_order =
  [ `ProjectV2ItemFieldValueOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_item_field_value_order.t *)

type project_v2_item_order = [ `ProjectV2ItemOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_item_order.t *)

type project_v2_iteration = [ `ProjectV2Iteration ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_iteration.t *)

type project_v2_iteration_field_configuration_input =
  [ `ProjectV2IterationFieldConfigurationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_iteration_field_configuration_input.t *)

type project_v2_multi_select_field_option_input =
  [ `ProjectV2MultiSelectFieldOptionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_multi_select_field_option_input.t *)

type project_v2_order = [ `ProjectV2Order ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_order.t *)

type project_v2_single_select_field_option_input =
  [ `ProjectV2SingleSelectFieldOptionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_single_select_field_option_input.t *)

type project_v2_status_order = [ `ProjectV2StatusOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_status_order.t *)

type project_v2_view_configuration_input =
  [ `ProjectV2ViewConfigurationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_view_configuration_input.t *)

type project_v2_view_order = [ `ProjectV2ViewOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_view_order.t *)

type project_v2_workflow_order =
  [ `ProjectV2WorkflowOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Project_v2_workflow_order.t *)

type promote_repository_custom_property_input =
  [ `PromoteRepositoryCustomPropertyInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Promote_repository_custom_property_input.t *)

type property_target_definition_input =
  [ `PropertyTargetDefinitionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Property_target_definition_input.t *)

type publish_sponsors_tier_input =
  [ `PublishSponsorsTierInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Publish_sponsors_tier_input.t *)

type pull_request_order = [ `PullRequestOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Pull_request_order.t *)

type pull_request_parameters_input =
  [ `PullRequestParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Pull_request_parameters_input.t *)

type reaction_order = [ `ReactionOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Reaction_order.t *)

type ref_name_condition_target_input =
  [ `RefNameConditionTargetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Ref_name_condition_target_input.t *)

type ref_order = [ `RefOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Ref_order.t *)

type ref_update = [ `RefUpdate ] Graphql_select.Input.t
(** @canonical Github_graphql.Ref_update.t *)

type regenerate_enterprise_identity_provider_recovery_codes_input =
  [ `RegenerateEnterpriseIdentityProviderRecoveryCodesInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Regenerate_enterprise_identity_provider_recovery_codes_input.t *)

type regenerate_verifiable_domain_token_input =
  [ `RegenerateVerifiableDomainTokenInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Regenerate_verifiable_domain_token_input.t *)

type reject_deployments_input =
  [ `RejectDeploymentsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Reject_deployments_input.t *)

type reject_pending_issue_suggestions_input =
  [ `RejectPendingIssueSuggestionsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Reject_pending_issue_suggestions_input.t *)

type release_order = [ `ReleaseOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Release_order.t *)

type remove_assignees_from_assignable_input =
  [ `RemoveAssigneesFromAssignableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_assignees_from_assignable_input.t *)

type remove_blocked_by_input = [ `RemoveBlockedByInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_blocked_by_input.t *)

type remove_close_issue_references_input =
  [ `RemoveCloseIssueReferencesInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_close_issue_references_input.t *)

type remove_enterprise_admin_input =
  [ `RemoveEnterpriseAdminInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_enterprise_admin_input.t *)

type remove_enterprise_identity_provider_input =
  [ `RemoveEnterpriseIdentityProviderInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_enterprise_identity_provider_input.t *)

type remove_enterprise_member_input =
  [ `RemoveEnterpriseMemberInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_enterprise_member_input.t *)

type remove_enterprise_organization_input =
  [ `RemoveEnterpriseOrganizationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_enterprise_organization_input.t *)

type remove_enterprise_support_entitlement_input =
  [ `RemoveEnterpriseSupportEntitlementInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_enterprise_support_entitlement_input.t *)

type remove_labels_from_labelable_input =
  [ `RemoveLabelsFromLabelableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_labels_from_labelable_input.t *)

type remove_outside_collaborator_input =
  [ `RemoveOutsideCollaboratorInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_outside_collaborator_input.t *)

type remove_pull_request_creation_cap_bypass_users_input =
  [ `RemovePullRequestCreationCapBypassUsersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_pull_request_creation_cap_bypass_users_input.t *)

type remove_reaction_input = [ `RemoveReactionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_reaction_input.t *)

type remove_relates_to_input = [ `RemoveRelatesToInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_relates_to_input.t *)

type remove_star_input = [ `RemoveStarInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_star_input.t *)

type remove_sub_issue_input = [ `RemoveSubIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_sub_issue_input.t *)

type remove_upvote_input = [ `RemoveUpvoteInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Remove_upvote_input.t *)

type reopen_discussion_input = [ `ReopenDiscussionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Reopen_discussion_input.t *)

type reopen_issue_input = [ `ReopenIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Reopen_issue_input.t *)

type reopen_pull_request_input =
  [ `ReopenPullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Reopen_pull_request_input.t *)

type reorder_environment_input =
  [ `ReorderEnvironmentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Reorder_environment_input.t *)

type replace_actors_for_assignable_input =
  [ `ReplaceActorsForAssignableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Replace_actors_for_assignable_input.t *)

type repository_id_condition_target_input =
  [ `RepositoryIdConditionTargetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_id_condition_target_input.t *)

type repository_invitation_order =
  [ `RepositoryInvitationOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_invitation_order.t *)

type repository_migration_order =
  [ `RepositoryMigrationOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_migration_order.t *)

type repository_name_condition_target_input =
  [ `RepositoryNameConditionTargetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_name_condition_target_input.t *)

type repository_order = [ `RepositoryOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_order.t *)

type repository_property_condition_target_input =
  [ `RepositoryPropertyConditionTargetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_property_condition_target_input.t *)

type repository_rule_conditions_input =
  [ `RepositoryRuleConditionsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_rule_conditions_input.t *)

type repository_rule_input = [ `RepositoryRuleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_rule_input.t *)

type repository_rule_order = [ `RepositoryRuleOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_rule_order.t *)

type repository_ruleset_bypass_actor_input =
  [ `RepositoryRulesetBypassActorInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Repository_ruleset_bypass_actor_input.t *)

type reprioritize_sub_issue_input =
  [ `ReprioritizeSubIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Reprioritize_sub_issue_input.t *)

type request_copilot_code_review_input =
  [ `RequestCopilotCodeReviewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Request_copilot_code_review_input.t *)

type request_reviews_by_login_input =
  [ `RequestReviewsByLoginInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Request_reviews_by_login_input.t *)

type request_reviews_input = [ `RequestReviewsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Request_reviews_input.t *)

type required_deployments_parameters_input =
  [ `RequiredDeploymentsParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Required_deployments_parameters_input.t *)

type required_reviewer_configuration_input =
  [ `RequiredReviewerConfigurationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Required_reviewer_configuration_input.t *)

type required_status_check_input =
  [ `RequiredStatusCheckInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Required_status_check_input.t *)

type required_status_checks_parameters_input =
  [ `RequiredStatusChecksParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Required_status_checks_parameters_input.t *)

type rerequest_check_suite_input =
  [ `RerequestCheckSuiteInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Rerequest_check_suite_input.t *)

type rerequest_reviews_input = [ `RerequestReviewsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Rerequest_reviews_input.t *)

type resolve_review_thread_input =
  [ `ResolveReviewThreadInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Resolve_review_thread_input.t *)

type retire_sponsors_tier_input =
  [ `RetireSponsorsTierInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Retire_sponsors_tier_input.t *)

type revert_pull_request_input =
  [ `RevertPullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Revert_pull_request_input.t *)

type revoke_enterprise_organizations_migrator_role_input =
  [ `RevokeEnterpriseOrganizationsMigratorRoleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Revoke_enterprise_organizations_migrator_role_input.t *)

type revoke_migrator_role_input =
  [ `RevokeMigratorRoleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Revoke_migrator_role_input.t *)

type rule_parameters_input = [ `RuleParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Rule_parameters_input.t *)

type saved_reply_order = [ `SavedReplyOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Saved_reply_order.t *)

type security_advisory_identifier_filter =
  [ `SecurityAdvisoryIdentifierFilter ] Graphql_select.Input.t
(** @canonical Github_graphql.Security_advisory_identifier_filter.t *)

type security_advisory_order = [ `SecurityAdvisoryOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Security_advisory_order.t *)

type security_vulnerability_order =
  [ `SecurityVulnerabilityOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Security_vulnerability_order.t *)

type set_enterprise_identity_provider_input =
  [ `SetEnterpriseIdentityProviderInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Set_enterprise_identity_provider_input.t *)

type set_issue_field_value_input =
  [ `SetIssueFieldValueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Set_issue_field_value_input.t *)

type set_issue_status_input = [ `SetIssueStatusInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Set_issue_status_input.t *)

type set_organization_interaction_limit_input =
  [ `SetOrganizationInteractionLimitInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Set_organization_interaction_limit_input.t *)

type set_repository_custom_property_values_input =
  [ `SetRepositoryCustomPropertyValuesInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Set_repository_custom_property_values_input.t *)

type set_repository_interaction_limit_input =
  [ `SetRepositoryInteractionLimitInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Set_repository_interaction_limit_input.t *)

type set_user_interaction_limit_input =
  [ `SetUserInteractionLimitInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Set_user_interaction_limit_input.t *)

type sponsor_and_lifetime_value_order =
  [ `SponsorAndLifetimeValueOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Sponsor_and_lifetime_value_order.t *)

type sponsor_order = [ `SponsorOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Sponsor_order.t *)

type sponsorable_order = [ `SponsorableOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Sponsorable_order.t *)

type sponsors_activity_order = [ `SponsorsActivityOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Sponsors_activity_order.t *)

type sponsors_tier_order = [ `SponsorsTierOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Sponsors_tier_order.t *)

type sponsorship_newsletter_order =
  [ `SponsorshipNewsletterOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Sponsorship_newsletter_order.t *)

type sponsorship_order = [ `SponsorshipOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Sponsorship_order.t *)

type star_order = [ `StarOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Star_order.t *)

type start_organization_migration_input =
  [ `StartOrganizationMigrationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Start_organization_migration_input.t *)

type start_repository_migration_input =
  [ `StartRepositoryMigrationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Start_repository_migration_input.t *)

type status_check_configuration_input =
  [ `StatusCheckConfigurationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Status_check_configuration_input.t *)

type submit_pull_request_review_input =
  [ `SubmitPullRequestReviewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Submit_pull_request_review_input.t *)

type tag_name_pattern_parameters_input =
  [ `TagNamePatternParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Tag_name_pattern_parameters_input.t *)

type team_member_order = [ `TeamMemberOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Team_member_order.t *)

type team_order = [ `TeamOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Team_order.t *)

type team_repository_order = [ `TeamRepositoryOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Team_repository_order.t *)

type transfer_enterprise_organization_input =
  [ `TransferEnterpriseOrganizationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Transfer_enterprise_organization_input.t *)

type transfer_issue_input = [ `TransferIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Transfer_issue_input.t *)

type unarchive_project_v2_item_input =
  [ `UnarchiveProjectV2ItemInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unarchive_project_v2_item_input.t *)

type unarchive_pull_request_input =
  [ `UnarchivePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unarchive_pull_request_input.t *)

type unarchive_repository_input =
  [ `UnarchiveRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unarchive_repository_input.t *)

type unfollow_organization_input =
  [ `UnfollowOrganizationInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unfollow_organization_input.t *)

type unfollow_user_input = [ `UnfollowUserInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unfollow_user_input.t *)

type unlink_project_v2_from_repository_input =
  [ `UnlinkProjectV2FromRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unlink_project_v2_from_repository_input.t *)

type unlink_project_v2_from_team_input =
  [ `UnlinkProjectV2FromTeamInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unlink_project_v2_from_team_input.t *)

type unlink_repository_from_project_input =
  [ `UnlinkRepositoryFromProjectInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unlink_repository_from_project_input.t *)

type unlock_lockable_input = [ `UnlockLockableInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unlock_lockable_input.t *)

type unmark_discussion_comment_as_answer_input =
  [ `UnmarkDiscussionCommentAsAnswerInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unmark_discussion_comment_as_answer_input.t *)

type unmark_file_as_viewed_input =
  [ `UnmarkFileAsViewedInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unmark_file_as_viewed_input.t *)

type unmark_issue_as_duplicate_input =
  [ `UnmarkIssueAsDuplicateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unmark_issue_as_duplicate_input.t *)

type unmark_project_v2_as_template_input =
  [ `UnmarkProjectV2AsTemplateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unmark_project_v2_as_template_input.t *)

type unminimize_comment_input =
  [ `UnminimizeCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unminimize_comment_input.t *)

type unpin_issue_comment_input =
  [ `UnpinIssueCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unpin_issue_comment_input.t *)

type unpin_issue_input = [ `UnpinIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unpin_issue_input.t *)

type unresolve_review_thread_input =
  [ `UnresolveReviewThreadInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Unresolve_review_thread_input.t *)

type update_branch_protection_rule_input =
  [ `UpdateBranchProtectionRuleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_branch_protection_rule_input.t *)

type update_check_run_input = [ `UpdateCheckRunInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_check_run_input.t *)

type update_check_suite_preferences_input =
  [ `UpdateCheckSuitePreferencesInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_check_suite_preferences_input.t *)

type update_discussion_comment_input =
  [ `UpdateDiscussionCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_discussion_comment_input.t *)

type update_discussion_input = [ `UpdateDiscussionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_discussion_input.t *)

type update_enterprise_administrator_role_input =
  [ `UpdateEnterpriseAdministratorRoleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_administrator_role_input.t *)

type update_enterprise_allow_private_repository_forking_setting_input =
  [ `UpdateEnterpriseAllowPrivateRepositoryForkingSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_allow_private_repository_forking_setting_input.t *)

type update_enterprise_copilot_code_review_policy_input =
  [ `UpdateEnterpriseCopilotCodeReviewPolicyInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_copilot_code_review_policy_input.t *)

type update_enterprise_default_repository_permission_setting_input =
  [ `UpdateEnterpriseDefaultRepositoryPermissionSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_default_repository_permission_setting_input.t *)

type update_enterprise_deploy_key_setting_input =
  [ `UpdateEnterpriseDeployKeySettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_deploy_key_setting_input.t *)

type update_enterprise_members_can_change_repository_visibility_setting_input =
  [ `UpdateEnterpriseMembersCanChangeRepositoryVisibilitySettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_change_repository_visibility_setting_input.t *)

type update_enterprise_members_can_create_repositories_setting_input =
  [ `UpdateEnterpriseMembersCanCreateRepositoriesSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_create_repositories_setting_input.t *)

type update_enterprise_members_can_delete_issues_setting_input =
  [ `UpdateEnterpriseMembersCanDeleteIssuesSettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_delete_issues_setting_input.t *)

type update_enterprise_members_can_delete_repositories_setting_input =
  [ `UpdateEnterpriseMembersCanDeleteRepositoriesSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_delete_repositories_setting_input.t *)

type update_enterprise_members_can_invite_collaborators_setting_input =
  [ `UpdateEnterpriseMembersCanInviteCollaboratorsSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_invite_collaborators_setting_input.t *)

type update_enterprise_members_can_make_purchases_setting_input =
  [ `UpdateEnterpriseMembersCanMakePurchasesSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_make_purchases_setting_input.t *)

type update_enterprise_members_can_update_protected_branches_setting_input =
  [ `UpdateEnterpriseMembersCanUpdateProtectedBranchesSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_update_protected_branches_setting_input.t *)

type update_enterprise_members_can_view_dependency_insights_setting_input =
  [ `UpdateEnterpriseMembersCanViewDependencyInsightsSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_members_can_view_dependency_insights_setting_input.t *)

type update_enterprise_organization_projects_setting_input =
  [ `UpdateEnterpriseOrganizationProjectsSettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_organization_projects_setting_input.t *)

type update_enterprise_owner_organization_role_input =
  [ `UpdateEnterpriseOwnerOrganizationRoleInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_owner_organization_role_input.t *)

type update_enterprise_profile_input =
  [ `UpdateEnterpriseProfileInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_profile_input.t *)

type update_enterprise_repository_projects_setting_input =
  [ `UpdateEnterpriseRepositoryProjectsSettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_repository_projects_setting_input.t *)

type update_enterprise_two_factor_authentication_disallowed_methods_setting_input =
  [ `UpdateEnterpriseTwoFactorAuthenticationDisallowedMethodsSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_two_factor_authentication_disallowed_methods_setting_input.t *)

type update_enterprise_two_factor_authentication_required_setting_input =
  [ `UpdateEnterpriseTwoFactorAuthenticationRequiredSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_enterprise_two_factor_authentication_required_setting_input.t *)

type update_environment_input =
  [ `UpdateEnvironmentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_environment_input.t *)

type update_ip_allow_list_enabled_setting_input =
  [ `UpdateIpAllowListEnabledSettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_ip_allow_list_enabled_setting_input.t *)

type update_ip_allow_list_entry_input =
  [ `UpdateIpAllowListEntryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_ip_allow_list_entry_input.t *)

type update_ip_allow_list_for_installed_apps_enabled_setting_input =
  [ `UpdateIpAllowListForInstalledAppsEnabledSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_ip_allow_list_for_installed_apps_enabled_setting_input.t *)

type update_ip_allow_list_user_level_enforcement_enabled_setting_input =
  [ `UpdateIpAllowListUserLevelEnforcementEnabledSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_ip_allow_list_user_level_enforcement_enabled_setting_input.t *)

type update_issue_comment_input =
  [ `UpdateIssueCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_issue_comment_input.t *)

type update_issue_field_input =
  [ `UpdateIssueFieldInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_issue_field_input.t *)

type update_issue_field_value_input =
  [ `UpdateIssueFieldValueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_issue_field_value_input.t *)

type update_issue_input = [ `UpdateIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_issue_input.t *)

type update_issue_issue_type_input =
  [ `UpdateIssueIssueTypeInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_issue_issue_type_input.t *)

type update_issue_type_input = [ `UpdateIssueTypeInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_issue_type_input.t *)

type update_label_input = [ `UpdateLabelInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_label_input.t *)

type update_notification_restriction_setting_input =
  [ `UpdateNotificationRestrictionSettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_notification_restriction_setting_input.t *)

type update_organization_allow_private_repository_forking_setting_input =
  [ `UpdateOrganizationAllowPrivateRepositoryForkingSettingInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_organization_allow_private_repository_forking_setting_input.t *)

type update_organization_copilot_code_review_policy_input =
  [ `UpdateOrganizationCopilotCodeReviewPolicyInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_organization_copilot_code_review_policy_input.t *)

type update_organization_copilot_code_review_runner_configuration_input =
  [ `UpdateOrganizationCopilotCodeReviewRunnerConfigurationInput ]
  Graphql_select.Input.t
(** @canonical Github_graphql.Update_organization_copilot_code_review_runner_configuration_input.t *)

type update_organization_copilot_code_review_settings_input =
  [ `UpdateOrganizationCopilotCodeReviewSettingsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_organization_copilot_code_review_settings_input.t *)

type update_organization_web_commit_signoff_setting_input =
  [ `UpdateOrganizationWebCommitSignoffSettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_organization_web_commit_signoff_setting_input.t *)

type update_parameters_input = [ `UpdateParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_parameters_input.t *)

type update_patreon_sponsorability_input =
  [ `UpdatePatreonSponsorabilityInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_patreon_sponsorability_input.t *)

type update_project_card_input =
  [ `UpdateProjectCardInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_card_input.t *)

type update_project_column_input =
  [ `UpdateProjectColumnInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_column_input.t *)

type update_project_input = [ `UpdateProjectInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_input.t *)

type update_project_v2_collaborators_input =
  [ `UpdateProjectV2CollaboratorsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_collaborators_input.t *)

type update_project_v2_draft_issue_input =
  [ `UpdateProjectV2DraftIssueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_draft_issue_input.t *)

type update_project_v2_field_input =
  [ `UpdateProjectV2FieldInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_field_input.t *)

type update_project_v2_input = [ `UpdateProjectV2Input ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_input.t *)

type update_project_v2_item_field_value_input =
  [ `UpdateProjectV2ItemFieldValueInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_item_field_value_input.t *)

type update_project_v2_item_position_input =
  [ `UpdateProjectV2ItemPositionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_item_position_input.t *)

type update_project_v2_status_update_input =
  [ `UpdateProjectV2StatusUpdateInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_status_update_input.t *)

type update_project_v2_view_input =
  [ `UpdateProjectV2ViewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_project_v2_view_input.t *)

type update_pull_request_branch_input =
  [ `UpdatePullRequestBranchInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_pull_request_branch_input.t *)

type update_pull_request_input =
  [ `UpdatePullRequestInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_pull_request_input.t *)

type update_pull_request_review_comment_input =
  [ `UpdatePullRequestReviewCommentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_pull_request_review_comment_input.t *)

type update_pull_request_review_input =
  [ `UpdatePullRequestReviewInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_pull_request_review_input.t *)

type update_ref_input = [ `UpdateRefInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_ref_input.t *)

type update_refs_input = [ `UpdateRefsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_refs_input.t *)

type update_repository_copilot_code_review_settings_input =
  [ `UpdateRepositoryCopilotCodeReviewSettingsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_repository_copilot_code_review_settings_input.t *)

type update_repository_custom_property_input =
  [ `UpdateRepositoryCustomPropertyInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_repository_custom_property_input.t *)

type update_repository_input = [ `UpdateRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_repository_input.t *)

type update_repository_ruleset_input =
  [ `UpdateRepositoryRulesetInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_repository_ruleset_input.t *)

type update_repository_web_commit_signoff_setting_input =
  [ `UpdateRepositoryWebCommitSignoffSettingInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_repository_web_commit_signoff_setting_input.t *)

type update_sponsorship_preferences_input =
  [ `UpdateSponsorshipPreferencesInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_sponsorship_preferences_input.t *)

type update_subscription_input =
  [ `UpdateSubscriptionInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_subscription_input.t *)

type update_team_review_assignment_input =
  [ `UpdateTeamReviewAssignmentInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_team_review_assignment_input.t *)

type update_teams_repository_input =
  [ `UpdateTeamsRepositoryInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_teams_repository_input.t *)

type update_topics_input = [ `UpdateTopicsInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_topics_input.t *)

type update_user_list_input = [ `UpdateUserListInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_user_list_input.t *)

type update_user_lists_for_item_input =
  [ `UpdateUserListsForItemInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Update_user_lists_for_item_input.t *)

type user_status_order = [ `UserStatusOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.User_status_order.t *)

type verifiable_domain_order = [ `VerifiableDomainOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Verifiable_domain_order.t *)

type verify_verifiable_domain_input =
  [ `VerifyVerifiableDomainInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Verify_verifiable_domain_input.t *)

type workflow_file_reference_input =
  [ `WorkflowFileReferenceInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Workflow_file_reference_input.t *)

type workflow_run_order = [ `WorkflowRunOrder ] Graphql_select.Input.t
(** @canonical Github_graphql.Workflow_run_order.t *)

type workflows_parameters_input =
  [ `WorkflowsParametersInput ] Graphql_select.Input.t
(** @canonical Github_graphql.Workflows_parameters_input.t *)
