(** The root of mutations, [Mutation].

The root query for implementing GraphQL mutations. *)

open Graphql_select
include Graphql_select.Mutation

(** Clear all of a customer's queued migrations

{ul
 {- [input]: Parameters for AbortQueuedMigrations}} *)
let abort_queued_migrations ~(input : Types.abort_queued_migrations_input)
    (sel : ('a, Types.abort_queued_migrations_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "abortQueuedMigrations" "AbortQueuedMigrationsPayload" Field.named
    ~args:[ Field.arg "input" "AbortQueuedMigrationsInput!" Input.jsont input ]
    sel

(** Abort a repository migration queued or in progress.

{ul
 {- [input]: Parameters for AbortRepositoryMigration}} *)
let abort_repository_migration ~(input : Types.abort_repository_migration_input)
    (sel : ('a, Types.abort_repository_migration_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "abortRepositoryMigration" "AbortRepositoryMigrationPayload"
    Field.named
    ~args:
      [ Field.arg "input" "AbortRepositoryMigrationInput!" Input.jsont input ]
    sel

(** Accepts a pending invitation for a user to become an administrator of an enterprise.

{ul
 {- [input]: Parameters for AcceptEnterpriseAdministratorInvitation}} *)
let accept_enterprise_administrator_invitation
    ~(input : Types.accept_enterprise_administrator_invitation_input)
    (sel :
      ('a, Types.accept_enterprise_administrator_invitation_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "acceptEnterpriseAdministratorInvitation"
    "AcceptEnterpriseAdministratorInvitationPayload" Field.named
    ~args:
      [
        Field.arg "input" "AcceptEnterpriseAdministratorInvitationInput!"
          Input.jsont input;
      ]
    sel

(** Accepts a pending invitation for a user to become an unaffiliated member of an enterprise.

{ul
 {- [input]: Parameters for AcceptEnterpriseMemberInvitation}} *)
let accept_enterprise_member_invitation
    ~(input : Types.accept_enterprise_member_invitation_input)
    (sel : ('a, Types.accept_enterprise_member_invitation_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "acceptEnterpriseMemberInvitation"
    "AcceptEnterpriseMemberInvitationPayload" Field.named
    ~args:
      [
        Field.arg "input" "AcceptEnterpriseMemberInvitationInput!" Input.jsont
          input;
      ]
    sel

(** Applies a suggested topic to the repository.

{ul
 {- [input]: Parameters for AcceptTopicSuggestion}} *)
let accept_topic_suggestion ~(input : Types.accept_topic_suggestion_input)
    (sel : ('a, Types.accept_topic_suggestion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "acceptTopicSuggestion" "AcceptTopicSuggestionPayload" Field.named
    ~args:[ Field.arg "input" "AcceptTopicSuggestionInput!" Input.jsont input ]
    sel

(** Access user namespace repository for a temporary duration.

{ul
 {- [input]: Parameters for AccessUserNamespaceRepository}} *)
let access_user_namespace_repository
    ~(input : Types.access_user_namespace_repository_input)
    (sel : ('a, Types.access_user_namespace_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "accessUserNamespaceRepository"
    "AccessUserNamespaceRepositoryPayload" Field.named
    ~args:
      [
        Field.arg "input" "AccessUserNamespaceRepositoryInput!" Input.jsont
          input;
      ]
    sel

(** Adds assignees to an assignable object.

{ul
 {- [input]: Parameters for AddAssigneesToAssignable}} *)
let add_assignees_to_assignable
    ~(input : Types.add_assignees_to_assignable_input)
    (sel : ('a, Types.add_assignees_to_assignable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addAssigneesToAssignable" "AddAssigneesToAssignablePayload"
    Field.named
    ~args:
      [ Field.arg "input" "AddAssigneesToAssignableInput!" Input.jsont input ]
    sel

(** Adds a 'blocked by' relationship to an issue.

{ul
 {- [input]: Parameters for AddBlockedBy}} *)
let add_blocked_by ~(input : Types.add_blocked_by_input)
    (sel : ('a, Types.add_blocked_by_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addBlockedBy" "AddBlockedByPayload" Field.named
    ~args:[ Field.arg "input" "AddBlockedByInput!" Input.jsont input ]
    sel

(** Adds one or more pull requests as manually linked closing references on an issue. The target must be an issue, not a pull request.

{ul
 {- [input]: Parameters for AddCloseIssueReferences}} *)
let add_close_issue_references ~(input : Types.add_close_issue_references_input)
    (sel : ('a, Types.add_close_issue_references_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addCloseIssueReferences" "AddCloseIssueReferencesPayload"
    Field.named
    ~args:
      [ Field.arg "input" "AddCloseIssueReferencesInput!" Input.jsont input ]
    sel

(** Adds a comment to an Issue or Pull Request.

{ul
 {- [input]: Parameters for AddComment}} *)
let add_comment ~(input : Types.add_comment_input)
    (sel : ('a, Types.add_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addComment" "AddCommentPayload" Field.named
    ~args:[ Field.arg "input" "AddCommentInput!" Input.jsont input ]
    sel

(** Adds a comment to a Discussion, possibly as a reply to another comment.

{ul
 {- [input]: Parameters for AddDiscussionComment}} *)
let add_discussion_comment ~(input : Types.add_discussion_comment_input)
    (sel : ('a, Types.add_discussion_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addDiscussionComment" "AddDiscussionCommentPayload" Field.named
    ~args:[ Field.arg "input" "AddDiscussionCommentInput!" Input.jsont input ]
    sel

(** Vote for an option in a discussion poll.

{ul
 {- [input]: Parameters for AddDiscussionPollVote}} *)
let add_discussion_poll_vote ~(input : Types.add_discussion_poll_vote_input)
    (sel : ('a, Types.add_discussion_poll_vote_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addDiscussionPollVote" "AddDiscussionPollVotePayload" Field.named
    ~args:[ Field.arg "input" "AddDiscussionPollVoteInput!" Input.jsont input ]
    sel

(** Adds enterprise members to an organization within the enterprise.

{ul
 {- [input]: Parameters for AddEnterpriseOrganizationMember}} *)
let add_enterprise_organization_member
    ~(input : Types.add_enterprise_organization_member_input)
    (sel : ('a, Types.add_enterprise_organization_member_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addEnterpriseOrganizationMember"
    "AddEnterpriseOrganizationMemberPayload" Field.named
    ~args:
      [
        Field.arg "input" "AddEnterpriseOrganizationMemberInput!" Input.jsont
          input;
      ]
    sel

(** Adds a support entitlement to an enterprise member.

{ul
 {- [input]: Parameters for AddEnterpriseSupportEntitlement}} *)
let add_enterprise_support_entitlement
    ~(input : Types.add_enterprise_support_entitlement_input)
    (sel : ('a, Types.add_enterprise_support_entitlement_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addEnterpriseSupportEntitlement"
    "AddEnterpriseSupportEntitlementPayload" Field.named
    ~args:
      [
        Field.arg "input" "AddEnterpriseSupportEntitlementInput!" Input.jsont
          input;
      ]
    sel

(** Adds labels to a labelable object.

{ul
 {- [input]: Parameters for AddLabelsToLabelable}} *)
let add_labels_to_labelable ~(input : Types.add_labels_to_labelable_input)
    (sel : ('a, Types.add_labels_to_labelable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addLabelsToLabelable" "AddLabelsToLabelablePayload" Field.named
    ~args:[ Field.arg "input" "AddLabelsToLabelableInput!" Input.jsont input ]
    sel

include (
  struct
    let add_project_card ~(input : Types.add_project_card_input)
        (sel : ('a, Types.add_project_card_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "addProjectCard" "AddProjectCardPayload" Field.named
        ~args:[ Field.arg "input" "AddProjectCardInput!" Input.jsont input ]
        sel
  end :
    sig
      val add_project_card :
        input:Types.add_project_card_input ->
        ('a, Types.add_project_card_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Adds a card to a ProjectColumn. Either [contentId] or [note] must be provided but {b not} both.

{ul
 {- [input]: Parameters for AddProjectCard}} *)
    end)

include (
  struct
    let add_project_column ~(input : Types.add_project_column_input)
        (sel : ('a, Types.add_project_column_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "addProjectColumn" "AddProjectColumnPayload" Field.named
        ~args:[ Field.arg "input" "AddProjectColumnInput!" Input.jsont input ]
        sel
  end :
    sig
      val add_project_column :
        input:Types.add_project_column_input ->
        ('a, Types.add_project_column_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Adds a column to a Project.

{ul
 {- [input]: Parameters for AddProjectColumn}} *)
    end)

(** Creates a new draft issue and add it to a Project.

{ul
 {- [input]: Parameters for AddProjectV2DraftIssue}} *)
let add_project_v2_draft_issue ~(input : Types.add_project_v2_draft_issue_input)
    (sel : ('a, Types.add_project_v2_draft_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addProjectV2DraftIssue" "AddProjectV2DraftIssuePayload" Field.named
    ~args:[ Field.arg "input" "AddProjectV2DraftIssueInput!" Input.jsont input ]
    sel

(** Links an existing content instance to a Project.

{ul
 {- [input]: Parameters for AddProjectV2ItemById}} *)
let add_project_v2_item_by_id ~(input : Types.add_project_v2_item_by_id_input)
    (sel : ('a, Types.add_project_v2_item_by_id_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addProjectV2ItemById" "AddProjectV2ItemByIdPayload" Field.named
    ~args:[ Field.arg "input" "AddProjectV2ItemByIdInput!" Input.jsont input ]
    sel

(** Add users to the pull request creation cap bypass list. Bypassed users can create pull requests regardless of the configured cap. Only users with maintainer permissions can manage the bypass list. You can add a maximum of 100 users per request. The bypass list can only hold a maximum of 100 users.

{ul
 {- [input]: Parameters for AddPullRequestCreationCapBypassUsers}} *)
let add_pull_request_creation_cap_bypass_users
    ~(input : Types.add_pull_request_creation_cap_bypass_users_input)
    (sel :
      ('a, Types.add_pull_request_creation_cap_bypass_users_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "addPullRequestCreationCapBypassUsers"
    "AddPullRequestCreationCapBypassUsersPayload" Field.named
    ~args:
      [
        Field.arg "input" "AddPullRequestCreationCapBypassUsersInput!"
          Input.jsont input;
      ]
    sel

(** Adds a review to a Pull Request.

{ul
 {- [input]: Parameters for AddPullRequestReview}} *)
let add_pull_request_review ~(input : Types.add_pull_request_review_input)
    (sel : ('a, Types.add_pull_request_review_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addPullRequestReview" "AddPullRequestReviewPayload" Field.named
    ~args:[ Field.arg "input" "AddPullRequestReviewInput!" Input.jsont input ]
    sel

(** Adds a comment to a review.

{ul
 {- [input]: Parameters for AddPullRequestReviewComment}} *)
let add_pull_request_review_comment
    ~(input : Types.add_pull_request_review_comment_input)
    (sel : ('a, Types.add_pull_request_review_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addPullRequestReviewComment" "AddPullRequestReviewCommentPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "AddPullRequestReviewCommentInput!" Input.jsont input;
      ]
    sel

(** Adds a new thread to a pending Pull Request Review.

{ul
 {- [input]: Parameters for AddPullRequestReviewThread}} *)
let add_pull_request_review_thread
    ~(input : Types.add_pull_request_review_thread_input)
    (sel : ('a, Types.add_pull_request_review_thread_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addPullRequestReviewThread" "AddPullRequestReviewThreadPayload"
    Field.named
    ~args:
      [ Field.arg "input" "AddPullRequestReviewThreadInput!" Input.jsont input ]
    sel

(** Adds a reply to an existing Pull Request Review Thread.

{ul
 {- [input]: Parameters for AddPullRequestReviewThreadReply}} *)
let add_pull_request_review_thread_reply
    ~(input : Types.add_pull_request_review_thread_reply_input)
    (sel : ('a, Types.add_pull_request_review_thread_reply_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "addPullRequestReviewThreadReply"
    "AddPullRequestReviewThreadReplyPayload" Field.named
    ~args:
      [
        Field.arg "input" "AddPullRequestReviewThreadReplyInput!" Input.jsont
          input;
      ]
    sel

(** Adds a reaction to a subject.

{ul
 {- [input]: Parameters for AddReaction}} *)
let add_reaction ~(input : Types.add_reaction_input)
    (sel : ('a, Types.add_reaction_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addReaction" "AddReactionPayload" Field.named
    ~args:[ Field.arg "input" "AddReactionInput!" Input.jsont input ]
    sel

(** Adds a 'relates to' relationship between two issues.

{ul
 {- [input]: Parameters for AddRelatesTo}} *)
let add_relates_to ~(input : Types.add_relates_to_input)
    (sel : ('a, Types.add_relates_to_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addRelatesTo" "AddRelatesToPayload" Field.named
    ~args:[ Field.arg "input" "AddRelatesToInput!" Input.jsont input ]
    sel

(** Adds a star to a Starrable.

{ul
 {- [input]: Parameters for AddStar}} *)
let add_star ~(input : Types.add_star_input)
    (sel : ('a, Types.add_star_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addStar" "AddStarPayload" Field.named
    ~args:[ Field.arg "input" "AddStarInput!" Input.jsont input ]
    sel

(** Adds a sub-issue to a given issue

{ul
 {- [input]: Parameters for AddSubIssue}} *)
let add_sub_issue ~(input : Types.add_sub_issue_input)
    (sel : ('a, Types.add_sub_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addSubIssue" "AddSubIssuePayload" Field.named
    ~args:[ Field.arg "input" "AddSubIssueInput!" Input.jsont input ]
    sel

(** Add an upvote to a discussion or discussion comment.

{ul
 {- [input]: Parameters for AddUpvote}} *)
let add_upvote ~(input : Types.add_upvote_input)
    (sel : ('a, Types.add_upvote_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addUpvote" "AddUpvotePayload" Field.named
    ~args:[ Field.arg "input" "AddUpvoteInput!" Input.jsont input ]
    sel

(** Adds a verifiable domain to an owning account.

{ul
 {- [input]: Parameters for AddVerifiableDomain}} *)
let add_verifiable_domain ~(input : Types.add_verifiable_domain_input)
    (sel : ('a, Types.add_verifiable_domain_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "addVerifiableDomain" "AddVerifiableDomainPayload" Field.named
    ~args:[ Field.arg "input" "AddVerifiableDomainInput!" Input.jsont input ]
    sel

(** Applies a batch of pending issue suggestions to an issue.

{ul
 {- [input]: Parameters for ApplyPendingIssueSuggestions}} *)
let apply_pending_issue_suggestions
    ~(input : Types.apply_pending_issue_suggestions_input)
    (sel : ('a, Types.apply_pending_issue_suggestions_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "applyPendingIssueSuggestions" "ApplyPendingIssueSuggestionsPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "ApplyPendingIssueSuggestionsInput!" Input.jsont input;
      ]
    sel

(** Approve all pending deployments under one or more environments

{ul
 {- [input]: Parameters for ApproveDeployments}} *)
let approve_deployments ~(input : Types.approve_deployments_input)
    (sel : ('a, Types.approve_deployments_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "approveDeployments" "ApproveDeploymentsPayload" Field.named
    ~args:[ Field.arg "input" "ApproveDeploymentsInput!" Input.jsont input ]
    sel

(** Approve a verifiable domain for notification delivery.

{ul
 {- [input]: Parameters for ApproveVerifiableDomain}} *)
let approve_verifiable_domain ~(input : Types.approve_verifiable_domain_input)
    (sel : ('a, Types.approve_verifiable_domain_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "approveVerifiableDomain" "ApproveVerifiableDomainPayload"
    Field.named
    ~args:
      [ Field.arg "input" "ApproveVerifiableDomainInput!" Input.jsont input ]
    sel

(** Archives a ProjectV2Item

{ul
 {- [input]: Parameters for ArchiveProjectV2Item}} *)
let archive_project_v2_item ~(input : Types.archive_project_v2_item_input)
    (sel : ('a, Types.archive_project_v2_item_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "archiveProjectV2Item" "ArchiveProjectV2ItemPayload" Field.named
    ~args:[ Field.arg "input" "ArchiveProjectV2ItemInput!" Input.jsont input ]
    sel

(** Archive a pull request. Closes and marks the pull request as archived. Users with the triage role or higher can archive pull requests.

{ul
 {- [input]: Parameters for ArchivePullRequest}} *)
let archive_pull_request ~(input : Types.archive_pull_request_input)
    (sel : ('a, Types.archive_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "archivePullRequest" "ArchivePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "ArchivePullRequestInput!" Input.jsont input ]
    sel

(** Marks a repository as archived.

{ul
 {- [input]: Parameters for ArchiveRepository}} *)
let archive_repository ~(input : Types.archive_repository_input)
    (sel : ('a, Types.archive_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "archiveRepository" "ArchiveRepositoryPayload" Field.named
    ~args:[ Field.arg "input" "ArchiveRepositoryInput!" Input.jsont input ]
    sel

(** Cancels a pending invitation for an administrator to join an enterprise.

{ul
 {- [input]: Parameters for CancelEnterpriseAdminInvitation}} *)
let cancel_enterprise_admin_invitation
    ~(input : Types.cancel_enterprise_admin_invitation_input)
    (sel : ('a, Types.cancel_enterprise_admin_invitation_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cancelEnterpriseAdminInvitation"
    "CancelEnterpriseAdminInvitationPayload" Field.named
    ~args:
      [
        Field.arg "input" "CancelEnterpriseAdminInvitationInput!" Input.jsont
          input;
      ]
    sel

(** Cancels a pending invitation for an unaffiliated member to join an enterprise.

{ul
 {- [input]: Parameters for CancelEnterpriseMemberInvitation}} *)
let cancel_enterprise_member_invitation
    ~(input : Types.cancel_enterprise_member_invitation_input)
    (sel : ('a, Types.cancel_enterprise_member_invitation_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "cancelEnterpriseMemberInvitation"
    "CancelEnterpriseMemberInvitationPayload" Field.named
    ~args:
      [
        Field.arg "input" "CancelEnterpriseMemberInvitationInput!" Input.jsont
          input;
      ]
    sel

(** Cancel an active sponsorship.

{ul
 {- [input]: Parameters for CancelSponsorship}} *)
let cancel_sponsorship ~(input : Types.cancel_sponsorship_input)
    (sel : ('a, Types.cancel_sponsorship_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cancelSponsorship" "CancelSponsorshipPayload" Field.named
    ~args:[ Field.arg "input" "CancelSponsorshipInput!" Input.jsont input ]
    sel

(** Update your status on GitHub.

{ul
 {- [input]: Parameters for ChangeUserStatus}} *)
let change_user_status ~(input : Types.change_user_status_input)
    (sel : ('a, Types.change_user_status_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "changeUserStatus" "ChangeUserStatusPayload" Field.named
    ~args:[ Field.arg "input" "ChangeUserStatusInput!" Input.jsont input ]
    sel

(** Clears all labels from a labelable object.

{ul
 {- [input]: Parameters for ClearLabelsFromLabelable}} *)
let clear_labels_from_labelable
    ~(input : Types.clear_labels_from_labelable_input)
    (sel : ('a, Types.clear_labels_from_labelable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "clearLabelsFromLabelable" "ClearLabelsFromLabelablePayload"
    Field.named
    ~args:
      [ Field.arg "input" "ClearLabelsFromLabelableInput!" Input.jsont input ]
    sel

(** This mutation clears the value of a field for an item in a Project. Currently only text, number, date, assignees, labels, single-select, multi-select, iteration and milestone fields are supported.

{ul
 {- [input]: Parameters for ClearProjectV2ItemFieldValue}} *)
let clear_project_v2_item_field_value
    ~(input : Types.clear_project_v2_item_field_value_input)
    (sel : ('a, Types.clear_project_v2_item_field_value_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "clearProjectV2ItemFieldValue" "ClearProjectV2ItemFieldValuePayload"
    Field.named
    ~args:
      [
        Field.arg "input" "ClearProjectV2ItemFieldValueInput!" Input.jsont input;
      ]
    sel

include (
  struct
    let clone_project ~(input : Types.clone_project_input)
        (sel : ('a, Types.clone_project_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "cloneProject" "CloneProjectPayload" Field.named
        ~args:[ Field.arg "input" "CloneProjectInput!" Input.jsont input ]
        sel
  end :
    sig
      val clone_project :
        input:Types.clone_project_input ->
        ('a, Types.clone_project_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Creates a new project by cloning configuration from an existing project.

{ul
 {- [input]: Parameters for CloneProject}} *)
    end)

(** Create a new repository with the same files and directory structure as a template repository.

{ul
 {- [input]: Parameters for CloneTemplateRepository}} *)
let clone_template_repository ~(input : Types.clone_template_repository_input)
    (sel : ('a, Types.clone_template_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cloneTemplateRepository" "CloneTemplateRepositoryPayload"
    Field.named
    ~args:
      [ Field.arg "input" "CloneTemplateRepositoryInput!" Input.jsont input ]
    sel

(** Close a discussion.

{ul
 {- [input]: Parameters for CloseDiscussion}} *)
let close_discussion ~(input : Types.close_discussion_input)
    (sel : ('a, Types.close_discussion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "closeDiscussion" "CloseDiscussionPayload" Field.named
    ~args:[ Field.arg "input" "CloseDiscussionInput!" Input.jsont input ]
    sel

(** Close an issue.

{ul
 {- [input]: Parameters for CloseIssue}} *)
let close_issue ~(input : Types.close_issue_input)
    (sel : ('a, Types.close_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "closeIssue" "CloseIssuePayload" Field.named
    ~args:[ Field.arg "input" "CloseIssueInput!" Input.jsont input ]
    sel

(** Close a pull request.

{ul
 {- [input]: Parameters for ClosePullRequest}} *)
let close_pull_request ~(input : Types.close_pull_request_input)
    (sel : ('a, Types.close_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "closePullRequest" "ClosePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "ClosePullRequestInput!" Input.jsont input ]
    sel

include (
  struct
    let convert_project_card_note_to_issue
        ~(input : Types.convert_project_card_note_to_issue_input)
        (sel :
          ('a, Types.convert_project_card_note_to_issue_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "convertProjectCardNoteToIssue"
        "ConvertProjectCardNoteToIssuePayload" Field.named
        ~args:
          [
            Field.arg "input" "ConvertProjectCardNoteToIssueInput!" Input.jsont
              input;
          ]
        sel
  end :
    sig
      val convert_project_card_note_to_issue :
        input:Types.convert_project_card_note_to_issue_input ->
        ('a, Types.convert_project_card_note_to_issue_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Convert a project note card to one associated with a newly created issue.

{ul
 {- [input]: Parameters for ConvertProjectCardNoteToIssue}} *)
    end)

(** Converts a projectV2 draft issue item to an issue.

{ul
 {- [input]: Parameters for ConvertProjectV2DraftIssueItemToIssue}} *)
let convert_project_v2_draft_issue_item_to_issue
    ~(input : Types.convert_project_v2_draft_issue_item_to_issue_input)
    (sel :
      ( 'a,
        Types.convert_project_v2_draft_issue_item_to_issue_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "convertProjectV2DraftIssueItemToIssue"
    "ConvertProjectV2DraftIssueItemToIssuePayload" Field.named
    ~args:
      [
        Field.arg "input" "ConvertProjectV2DraftIssueItemToIssueInput!"
          Input.jsont input;
      ]
    sel

(** Converts a pull request to draft

{ul
 {- [input]: Parameters for ConvertPullRequestToDraft}} *)
let convert_pull_request_to_draft
    ~(input : Types.convert_pull_request_to_draft_input)
    (sel : ('a, Types.convert_pull_request_to_draft_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "convertPullRequestToDraft" "ConvertPullRequestToDraftPayload"
    Field.named
    ~args:
      [ Field.arg "input" "ConvertPullRequestToDraftInput!" Input.jsont input ]
    sel

(** Copy a project.

{ul
 {- [input]: Parameters for CopyProjectV2}} *)
let copy_project_v2 ~(input : Types.copy_project_v2_input)
    (sel : ('a, Types.copy_project_v2_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "copyProjectV2" "CopyProjectV2Payload" Field.named
    ~args:[ Field.arg "input" "CopyProjectV2Input!" Input.jsont input ]
    sel

(** Invites a user to claim reattributable data

{ul
 {- [input]: Parameters for CreateAttributionInvitation}} *)
let create_attribution_invitation
    ~(input : Types.create_attribution_invitation_input)
    (sel : ('a, Types.create_attribution_invitation_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createAttributionInvitation" "CreateAttributionInvitationPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "CreateAttributionInvitationInput!" Input.jsont input;
      ]
    sel

(** Create a new branch protection rule

{ul
 {- [input]: Parameters for CreateBranchProtectionRule}} *)
let create_branch_protection_rule
    ~(input : Types.create_branch_protection_rule_input)
    (sel : ('a, Types.create_branch_protection_rule_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createBranchProtectionRule" "CreateBranchProtectionRulePayload"
    Field.named
    ~args:
      [ Field.arg "input" "CreateBranchProtectionRuleInput!" Input.jsont input ]
    sel

(** Create a check run.

{ul
 {- [input]: Parameters for CreateCheckRun}} *)
let create_check_run ~(input : Types.create_check_run_input)
    (sel : ('a, Types.create_check_run_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createCheckRun" "CreateCheckRunPayload" Field.named
    ~args:[ Field.arg "input" "CreateCheckRunInput!" Input.jsont input ]
    sel

(** Create a check suite

{ul
 {- [input]: Parameters for CreateCheckSuite}} *)
let create_check_suite ~(input : Types.create_check_suite_input)
    (sel : ('a, Types.create_check_suite_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createCheckSuite" "CreateCheckSuitePayload" Field.named
    ~args:[ Field.arg "input" "CreateCheckSuiteInput!" Input.jsont input ]
    sel

(** Appends a commit to the given branch as the authenticated user.

This mutation creates a commit whose parent is the HEAD of the provided branch and also updates that branch to point to the new commit. It can be thought of as similar to [git commit].

{b Locating a Branch}

Commits are appended to a [branch] of type [Ref]. This must refer to a git branch (i.e.  the fully qualified path must begin with [refs/heads/], although including this prefix is optional.

Callers may specify the [branch] to commit to either by its global node ID or by passing both of [repositoryNameWithOwner] and [refName].  For more details see the documentation for [CommittableBranch].

{b Describing Changes}

[fileChanges] are specified as a [FilesChanges] object describing [FileAdditions] and [FileDeletions].

Please see the documentation for [FileChanges] for more information on how to use this argument to describe any set of file changes.

{b Authorship}

Similar to the web commit interface, this mutation does not support specifying the author or committer of the commit and will not add support for this in the future.

A commit created by a successful execution of this mutation will be authored by the owner of the credential which authenticates the API request.  The committer will be identical to that of commits authored using the web interface.

If you need full control over author and committer information, please use the Git Database REST API instead.

{b Commit Signing}

Commits made using this mutation are automatically signed by GitHub if supported and will be marked as verified in the user interface.

{ul
 {- [input]: Parameters for CreateCommitOnBranch}} *)
let create_commit_on_branch ~(input : Types.create_commit_on_branch_input)
    (sel : ('a, Types.create_commit_on_branch_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createCommitOnBranch" "CreateCommitOnBranchPayload" Field.named
    ~args:[ Field.arg "input" "CreateCommitOnBranchInput!" Input.jsont input ]
    sel

(** Creates a new deployment event.

{ul
 {- [input]: Parameters for CreateDeployment}} *)
let create_deployment ~(input : Types.create_deployment_input)
    (sel : ('a, Types.create_deployment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createDeployment" "CreateDeploymentPayload" Field.named
    ~args:[ Field.arg "input" "CreateDeploymentInput!" Input.jsont input ]
    sel

(** Create a deployment status.

{ul
 {- [input]: Parameters for CreateDeploymentStatus}} *)
let create_deployment_status ~(input : Types.create_deployment_status_input)
    (sel : ('a, Types.create_deployment_status_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createDeploymentStatus" "CreateDeploymentStatusPayload" Field.named
    ~args:[ Field.arg "input" "CreateDeploymentStatusInput!" Input.jsont input ]
    sel

(** Create a discussion.

{ul
 {- [input]: Parameters for CreateDiscussion}} *)
let create_discussion ~(input : Types.create_discussion_input)
    (sel : ('a, Types.create_discussion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createDiscussion" "CreateDiscussionPayload" Field.named
    ~args:[ Field.arg "input" "CreateDiscussionInput!" Input.jsont input ]
    sel

(** Creates an organization as part of an enterprise account. User-authenticated requests make the viewer an owner. Users listed in [adminLogins] are invited as owners unless owner invitations are disabled, in which case they are added directly. Installation requests also add existing enterprise members directly. Invitation failures do not roll back organization creation. A personal access token used to create an organization is implicitly permitted to update the organization it created, if the organization is part of an enterprise that has SAML enabled or uses Enterprise Managed Users. If the organization is not part of such an enterprise, and instead has SAML enabled for it individually, the token will then require SAML authorization to continue working against that organization.

{ul
 {- [input]: Parameters for CreateEnterpriseOrganization}} *)
let create_enterprise_organization
    ~(input : Types.create_enterprise_organization_input)
    (sel : ('a, Types.create_enterprise_organization_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createEnterpriseOrganization" "CreateEnterpriseOrganizationPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "CreateEnterpriseOrganizationInput!" Input.jsont input;
      ]
    sel

(** Creates an environment or simply returns it if already exists.

{ul
 {- [input]: Parameters for CreateEnvironment}} *)
let create_environment ~(input : Types.create_environment_input)
    (sel : ('a, Types.create_environment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createEnvironment" "CreateEnvironmentPayload" Field.named
    ~args:[ Field.arg "input" "CreateEnvironmentInput!" Input.jsont input ]
    sel

(** Creates a new IP allow list entry.

{ul
 {- [input]: Parameters for CreateIpAllowListEntry}} *)
let create_ip_allow_list_entry ~(input : Types.create_ip_allow_list_entry_input)
    (sel : ('a, Types.create_ip_allow_list_entry_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createIpAllowListEntry" "CreateIpAllowListEntryPayload" Field.named
    ~args:[ Field.arg "input" "CreateIpAllowListEntryInput!" Input.jsont input ]
    sel

(** Creates a new issue.

{ul
 {- [input]: Parameters for CreateIssue}} *)
let create_issue ~(input : Types.create_issue_input)
    (sel : ('a, Types.create_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createIssue" "CreateIssuePayload" Field.named
    ~args:[ Field.arg "input" "CreateIssueInput!" Input.jsont input ]
    sel

(** Creates a new issue field.

{ul
 {- [input]: Parameters for CreateIssueField}} *)
let create_issue_field ~(input : Types.create_issue_field_input)
    (sel : ('a, Types.create_issue_field_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createIssueField" "CreateIssueFieldPayload" Field.named
    ~args:[ Field.arg "input" "CreateIssueFieldInput!" Input.jsont input ]
    sel

(** Creates a new issue field value for an issue.

{ul
 {- [input]: Parameters for CreateIssueFieldValue}} *)
let create_issue_field_value ~(input : Types.create_issue_field_value_input)
    (sel : ('a, Types.create_issue_field_value_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createIssueFieldValue" "CreateIssueFieldValuePayload" Field.named
    ~args:[ Field.arg "input" "CreateIssueFieldValueInput!" Input.jsont input ]
    sel

(** Creates a new issue type

{ul
 {- [input]: Parameters for CreateIssueType}} *)
let create_issue_type ~(input : Types.create_issue_type_input)
    (sel : ('a, Types.create_issue_type_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createIssueType" "CreateIssueTypePayload" Field.named
    ~args:[ Field.arg "input" "CreateIssueTypeInput!" Input.jsont input ]
    sel

(** Creates a new label.

{ul
 {- [input]: Parameters for CreateLabel}} *)
let create_label ~(input : Types.create_label_input)
    (sel : ('a, Types.create_label_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createLabel" "CreateLabelPayload" Field.named
    ~args:[ Field.arg "input" "CreateLabelInput!" Input.jsont input ]
    sel

(** Create a branch linked to an issue.

{ul
 {- [input]: Parameters for CreateLinkedBranch}} *)
let create_linked_branch ~(input : Types.create_linked_branch_input)
    (sel : ('a, Types.create_linked_branch_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createLinkedBranch" "CreateLinkedBranchPayload" Field.named
    ~args:[ Field.arg "input" "CreateLinkedBranchInput!" Input.jsont input ]
    sel

(** Creates a GitHub Enterprise Importer (GEI) migration source.

{ul
 {- [input]: Parameters for CreateMigrationSource}} *)
let create_migration_source ~(input : Types.create_migration_source_input)
    (sel : ('a, Types.create_migration_source_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createMigrationSource" "CreateMigrationSourcePayload" Field.named
    ~args:[ Field.arg "input" "CreateMigrationSourceInput!" Input.jsont input ]
    sel

include (
  struct
    let create_project ~(input : Types.create_project_input)
        (sel : ('a, Types.create_project_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "createProject" "CreateProjectPayload" Field.named
        ~args:[ Field.arg "input" "CreateProjectInput!" Input.jsont input ]
        sel
  end :
    sig
      val create_project :
        input:Types.create_project_input ->
        ('a, Types.create_project_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Creates a new project.

{ul
 {- [input]: Parameters for CreateProject}} *)
    end)

(** Creates a new project.

{ul
 {- [input]: Parameters for CreateProjectV2}} *)
let create_project_v2 ~(input : Types.create_project_v2_input)
    (sel : ('a, Types.create_project_v2_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createProjectV2" "CreateProjectV2Payload" Field.named
    ~args:[ Field.arg "input" "CreateProjectV2Input!" Input.jsont input ]
    sel

(** Create a new project field.

{ul
 {- [input]: Parameters for CreateProjectV2Field}} *)
let create_project_v2_field ~(input : Types.create_project_v2_field_input)
    (sel : ('a, Types.create_project_v2_field_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createProjectV2Field" "CreateProjectV2FieldPayload" Field.named
    ~args:[ Field.arg "input" "CreateProjectV2FieldInput!" Input.jsont input ]
    sel

(** Create a new project issue field.

{ul
 {- [input]: Parameters for CreateProjectV2IssueField}} *)
let create_project_v2_issue_field
    ~(input : Types.create_project_v2_issue_field_input)
    (sel : ('a, Types.create_project_v2_issue_field_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createProjectV2IssueField" "CreateProjectV2IssueFieldPayload"
    Field.named
    ~args:
      [ Field.arg "input" "CreateProjectV2IssueFieldInput!" Input.jsont input ]
    sel

(** Creates a status update within a Project.

{ul
 {- [input]: Parameters for CreateProjectV2StatusUpdate}} *)
let create_project_v2_status_update
    ~(input : Types.create_project_v2_status_update_input)
    (sel : ('a, Types.create_project_v2_status_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createProjectV2StatusUpdate" "CreateProjectV2StatusUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "input" "CreateProjectV2StatusUpdateInput!" Input.jsont input;
      ]
    sel

(** Creates a new view in a project.

{ul
 {- [input]: Parameters for CreateProjectV2View}} *)
let create_project_v2_view ~(input : Types.create_project_v2_view_input)
    (sel : ('a, Types.create_project_v2_view_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createProjectV2View" "CreateProjectV2ViewPayload" Field.named
    ~args:[ Field.arg "input" "CreateProjectV2ViewInput!" Input.jsont input ]
    sel

(** Create a new pull request

{ul
 {- [input]: Parameters for CreatePullRequest}} *)
let create_pull_request ~(input : Types.create_pull_request_input)
    (sel : ('a, Types.create_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createPullRequest" "CreatePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "CreatePullRequestInput!" Input.jsont input ]
    sel

(** Create a new Git Ref.

{ul
 {- [input]: Parameters for CreateRef}} *)
let create_ref ~(input : Types.create_ref_input)
    (sel : ('a, Types.create_ref_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createRef" "CreateRefPayload" Field.named
    ~args:[ Field.arg "input" "CreateRefInput!" Input.jsont input ]
    sel

(** Create a new repository.

{ul
 {- [input]: Parameters for CreateRepository}} *)
let create_repository ~(input : Types.create_repository_input)
    (sel : ('a, Types.create_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createRepository" "CreateRepositoryPayload" Field.named
    ~args:[ Field.arg "input" "CreateRepositoryInput!" Input.jsont input ]
    sel

(** Create a repository custom property.

{ul
 {- [input]: Parameters for CreateRepositoryCustomProperty}} *)
let create_repository_custom_property
    ~(input : Types.create_repository_custom_property_input)
    (sel : ('a, Types.create_repository_custom_property_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createRepositoryCustomProperty"
    "CreateRepositoryCustomPropertyPayload" Field.named
    ~args:
      [
        Field.arg "input" "CreateRepositoryCustomPropertyInput!" Input.jsont
          input;
      ]
    sel

(** Create a repository ruleset

{ul
 {- [input]: Parameters for CreateRepositoryRuleset}} *)
let create_repository_ruleset ~(input : Types.create_repository_ruleset_input)
    (sel : ('a, Types.create_repository_ruleset_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createRepositoryRuleset" "CreateRepositoryRulesetPayload"
    Field.named
    ~args:
      [ Field.arg "input" "CreateRepositoryRulesetInput!" Input.jsont input ]
    sel

(** Create a GitHub Sponsors profile to allow others to sponsor you or your organization.

{ul
 {- [input]: Parameters for CreateSponsorsListing}} *)
let create_sponsors_listing ~(input : Types.create_sponsors_listing_input)
    (sel : ('a, Types.create_sponsors_listing_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createSponsorsListing" "CreateSponsorsListingPayload" Field.named
    ~args:[ Field.arg "input" "CreateSponsorsListingInput!" Input.jsont input ]
    sel

(** Create a new payment tier for your GitHub Sponsors profile.

{ul
 {- [input]: Parameters for CreateSponsorsTier}} *)
let create_sponsors_tier ~(input : Types.create_sponsors_tier_input)
    (sel : ('a, Types.create_sponsors_tier_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createSponsorsTier" "CreateSponsorsTierPayload" Field.named
    ~args:[ Field.arg "input" "CreateSponsorsTierInput!" Input.jsont input ]
    sel

(** Start a new sponsorship of a maintainer in GitHub Sponsors, or reactivate a past sponsorship.

{ul
 {- [input]: Parameters for CreateSponsorship}} *)
let create_sponsorship ~(input : Types.create_sponsorship_input)
    (sel : ('a, Types.create_sponsorship_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createSponsorship" "CreateSponsorshipPayload" Field.named
    ~args:[ Field.arg "input" "CreateSponsorshipInput!" Input.jsont input ]
    sel

(** Make many sponsorships for different sponsorable users or organizations at once. Can only sponsor those who have a public GitHub Sponsors profile.

{ul
 {- [input]: Parameters for CreateSponsorships}} *)
let create_sponsorships ~(input : Types.create_sponsorships_input)
    (sel : ('a, Types.create_sponsorships_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createSponsorships" "CreateSponsorshipsPayload" Field.named
    ~args:[ Field.arg "input" "CreateSponsorshipsInput!" Input.jsont input ]
    sel

(** Creates a new user list.

{ul
 {- [input]: Parameters for CreateUserList}} *)
let create_user_list ~(input : Types.create_user_list_input)
    (sel : ('a, Types.create_user_list_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "createUserList" "CreateUserListPayload" Field.named
    ~args:[ Field.arg "input" "CreateUserListInput!" Input.jsont input ]
    sel

(** Rejects a suggested topic for the repository.

{ul
 {- [input]: Parameters for DeclineTopicSuggestion}} *)
let decline_topic_suggestion ~(input : Types.decline_topic_suggestion_input)
    (sel : ('a, Types.decline_topic_suggestion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "declineTopicSuggestion" "DeclineTopicSuggestionPayload" Field.named
    ~args:[ Field.arg "input" "DeclineTopicSuggestionInput!" Input.jsont input ]
    sel

(** Delete a branch protection rule

{ul
 {- [input]: Parameters for DeleteBranchProtectionRule}} *)
let delete_branch_protection_rule
    ~(input : Types.delete_branch_protection_rule_input)
    (sel : ('a, Types.delete_branch_protection_rule_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteBranchProtectionRule" "DeleteBranchProtectionRulePayload"
    Field.named
    ~args:
      [ Field.arg "input" "DeleteBranchProtectionRuleInput!" Input.jsont input ]
    sel

(** Deletes a deployment.

{ul
 {- [input]: Parameters for DeleteDeployment}} *)
let delete_deployment ~(input : Types.delete_deployment_input)
    (sel : ('a, Types.delete_deployment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteDeployment" "DeleteDeploymentPayload" Field.named
    ~args:[ Field.arg "input" "DeleteDeploymentInput!" Input.jsont input ]
    sel

(** Delete a discussion and all of its replies.

{ul
 {- [input]: Parameters for DeleteDiscussion}} *)
let delete_discussion ~(input : Types.delete_discussion_input)
    (sel : ('a, Types.delete_discussion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteDiscussion" "DeleteDiscussionPayload" Field.named
    ~args:[ Field.arg "input" "DeleteDiscussionInput!" Input.jsont input ]
    sel

(** Delete a discussion comment. If it has replies, wipe it instead.

{ul
 {- [input]: Parameters for DeleteDiscussionComment}} *)
let delete_discussion_comment ~(input : Types.delete_discussion_comment_input)
    (sel : ('a, Types.delete_discussion_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteDiscussionComment" "DeleteDiscussionCommentPayload"
    Field.named
    ~args:
      [ Field.arg "input" "DeleteDiscussionCommentInput!" Input.jsont input ]
    sel

(** Deletes an environment

{ul
 {- [input]: Parameters for DeleteEnvironment}} *)
let delete_environment ~(input : Types.delete_environment_input)
    (sel : ('a, Types.delete_environment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteEnvironment" "DeleteEnvironmentPayload" Field.named
    ~args:[ Field.arg "input" "DeleteEnvironmentInput!" Input.jsont input ]
    sel

(** Deletes an IP allow list entry.

{ul
 {- [input]: Parameters for DeleteIpAllowListEntry}} *)
let delete_ip_allow_list_entry ~(input : Types.delete_ip_allow_list_entry_input)
    (sel : ('a, Types.delete_ip_allow_list_entry_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteIpAllowListEntry" "DeleteIpAllowListEntryPayload" Field.named
    ~args:[ Field.arg "input" "DeleteIpAllowListEntryInput!" Input.jsont input ]
    sel

(** Deletes an Issue object.

{ul
 {- [input]: Parameters for DeleteIssue}} *)
let delete_issue ~(input : Types.delete_issue_input)
    (sel : ('a, Types.delete_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteIssue" "DeleteIssuePayload" Field.named
    ~args:[ Field.arg "input" "DeleteIssueInput!" Input.jsont input ]
    sel

(** Deletes an IssueComment object.

{ul
 {- [input]: Parameters for DeleteIssueComment}} *)
let delete_issue_comment ~(input : Types.delete_issue_comment_input)
    (sel : ('a, Types.delete_issue_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteIssueComment" "DeleteIssueCommentPayload" Field.named
    ~args:[ Field.arg "input" "DeleteIssueCommentInput!" Input.jsont input ]
    sel

(** Deletes an issue field.

{ul
 {- [input]: Parameters for DeleteIssueField}} *)
let delete_issue_field ~(input : Types.delete_issue_field_input)
    (sel : ('a, Types.delete_issue_field_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteIssueField" "DeleteIssueFieldPayload" Field.named
    ~args:[ Field.arg "input" "DeleteIssueFieldInput!" Input.jsont input ]
    sel

(** Deletes an issue field value from an issue.

{ul
 {- [input]: Parameters for DeleteIssueFieldValue}} *)
let delete_issue_field_value ~(input : Types.delete_issue_field_value_input)
    (sel : ('a, Types.delete_issue_field_value_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteIssueFieldValue" "DeleteIssueFieldValuePayload" Field.named
    ~args:[ Field.arg "input" "DeleteIssueFieldValueInput!" Input.jsont input ]
    sel

(** Delete an issue type

{ul
 {- [input]: Parameters for DeleteIssueType}} *)
let delete_issue_type ~(input : Types.delete_issue_type_input)
    (sel : ('a, Types.delete_issue_type_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteIssueType" "DeleteIssueTypePayload" Field.named
    ~args:[ Field.arg "input" "DeleteIssueTypeInput!" Input.jsont input ]
    sel

(** Deletes a label.

{ul
 {- [input]: Parameters for DeleteLabel}} *)
let delete_label ~(input : Types.delete_label_input)
    (sel : ('a, Types.delete_label_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteLabel" "DeleteLabelPayload" Field.named
    ~args:[ Field.arg "input" "DeleteLabelInput!" Input.jsont input ]
    sel

(** Unlink a branch from an issue.

{ul
 {- [input]: Parameters for DeleteLinkedBranch}} *)
let delete_linked_branch ~(input : Types.delete_linked_branch_input)
    (sel : ('a, Types.delete_linked_branch_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteLinkedBranch" "DeleteLinkedBranchPayload" Field.named
    ~args:[ Field.arg "input" "DeleteLinkedBranchInput!" Input.jsont input ]
    sel

(** Delete a package version.

{ul
 {- [input]: Parameters for DeletePackageVersion}} *)
let delete_package_version ~(input : Types.delete_package_version_input)
    (sel : ('a, Types.delete_package_version_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deletePackageVersion" "DeletePackageVersionPayload" Field.named
    ~args:[ Field.arg "input" "DeletePackageVersionInput!" Input.jsont input ]
    sel

include (
  struct
    let delete_project ~(input : Types.delete_project_input)
        (sel : ('a, Types.delete_project_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "deleteProject" "DeleteProjectPayload" Field.named
        ~args:[ Field.arg "input" "DeleteProjectInput!" Input.jsont input ]
        sel
  end :
    sig
      val delete_project :
        input:Types.delete_project_input ->
        ('a, Types.delete_project_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Deletes a project.

{ul
 {- [input]: Parameters for DeleteProject}} *)
    end)

include (
  struct
    let delete_project_card ~(input : Types.delete_project_card_input)
        (sel : ('a, Types.delete_project_card_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "deleteProjectCard" "DeleteProjectCardPayload" Field.named
        ~args:[ Field.arg "input" "DeleteProjectCardInput!" Input.jsont input ]
        sel
  end :
    sig
      val delete_project_card :
        input:Types.delete_project_card_input ->
        ('a, Types.delete_project_card_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Deletes a project card.

{ul
 {- [input]: Parameters for DeleteProjectCard}} *)
    end)

include (
  struct
    let delete_project_column ~(input : Types.delete_project_column_input)
        (sel : ('a, Types.delete_project_column_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "deleteProjectColumn" "DeleteProjectColumnPayload" Field.named
        ~args:
          [ Field.arg "input" "DeleteProjectColumnInput!" Input.jsont input ]
        sel
  end :
    sig
      val delete_project_column :
        input:Types.delete_project_column_input ->
        ('a, Types.delete_project_column_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Deletes a project column.

{ul
 {- [input]: Parameters for DeleteProjectColumn}} *)
    end)

(** Delete a project.

{ul
 {- [input]: Parameters for DeleteProjectV2}} *)
let delete_project_v2 ~(input : Types.delete_project_v2_input)
    (sel : ('a, Types.delete_project_v2_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteProjectV2" "DeleteProjectV2Payload" Field.named
    ~args:[ Field.arg "input" "DeleteProjectV2Input!" Input.jsont input ]
    sel

(** Delete a project field.

{ul
 {- [input]: Parameters for DeleteProjectV2Field}} *)
let delete_project_v2_field ~(input : Types.delete_project_v2_field_input)
    (sel : ('a, Types.delete_project_v2_field_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteProjectV2Field" "DeleteProjectV2FieldPayload" Field.named
    ~args:[ Field.arg "input" "DeleteProjectV2FieldInput!" Input.jsont input ]
    sel

(** Deletes an item from a Project.

{ul
 {- [input]: Parameters for DeleteProjectV2Item}} *)
let delete_project_v2_item ~(input : Types.delete_project_v2_item_input)
    (sel : ('a, Types.delete_project_v2_item_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteProjectV2Item" "DeleteProjectV2ItemPayload" Field.named
    ~args:[ Field.arg "input" "DeleteProjectV2ItemInput!" Input.jsont input ]
    sel

(** Deletes a project status update.

{ul
 {- [input]: Parameters for DeleteProjectV2StatusUpdate}} *)
let delete_project_v2_status_update
    ~(input : Types.delete_project_v2_status_update_input)
    (sel : ('a, Types.delete_project_v2_status_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteProjectV2StatusUpdate" "DeleteProjectV2StatusUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "input" "DeleteProjectV2StatusUpdateInput!" Input.jsont input;
      ]
    sel

(** Deletes a view from a project.

{ul
 {- [input]: Parameters for DeleteProjectV2View}} *)
let delete_project_v2_view ~(input : Types.delete_project_v2_view_input)
    (sel : ('a, Types.delete_project_v2_view_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteProjectV2View" "DeleteProjectV2ViewPayload" Field.named
    ~args:[ Field.arg "input" "DeleteProjectV2ViewInput!" Input.jsont input ]
    sel

(** Deletes a project workflow.

{ul
 {- [input]: Parameters for DeleteProjectV2Workflow}} *)
let delete_project_v2_workflow ~(input : Types.delete_project_v2_workflow_input)
    (sel : ('a, Types.delete_project_v2_workflow_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteProjectV2Workflow" "DeleteProjectV2WorkflowPayload"
    Field.named
    ~args:
      [ Field.arg "input" "DeleteProjectV2WorkflowInput!" Input.jsont input ]
    sel

(** Deletes a pull request review.

{ul
 {- [input]: Parameters for DeletePullRequestReview}} *)
let delete_pull_request_review ~(input : Types.delete_pull_request_review_input)
    (sel : ('a, Types.delete_pull_request_review_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deletePullRequestReview" "DeletePullRequestReviewPayload"
    Field.named
    ~args:
      [ Field.arg "input" "DeletePullRequestReviewInput!" Input.jsont input ]
    sel

(** Deletes a pull request review comment.

{ul
 {- [input]: Parameters for DeletePullRequestReviewComment}} *)
let delete_pull_request_review_comment
    ~(input : Types.delete_pull_request_review_comment_input)
    (sel : ('a, Types.delete_pull_request_review_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deletePullRequestReviewComment"
    "DeletePullRequestReviewCommentPayload" Field.named
    ~args:
      [
        Field.arg "input" "DeletePullRequestReviewCommentInput!" Input.jsont
          input;
      ]
    sel

(** Delete a Git Ref.

{ul
 {- [input]: Parameters for DeleteRef}} *)
let delete_ref ~(input : Types.delete_ref_input)
    (sel : ('a, Types.delete_ref_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteRef" "DeleteRefPayload" Field.named
    ~args:[ Field.arg "input" "DeleteRefInput!" Input.jsont input ]
    sel

(** Delete a repository custom property.

{ul
 {- [input]: Parameters for DeleteRepositoryCustomProperty}} *)
let delete_repository_custom_property
    ~(input : Types.delete_repository_custom_property_input)
    (sel : ('a, Types.delete_repository_custom_property_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteRepositoryCustomProperty"
    "DeleteRepositoryCustomPropertyPayload" Field.named
    ~args:
      [
        Field.arg "input" "DeleteRepositoryCustomPropertyInput!" Input.jsont
          input;
      ]
    sel

(** Delete a repository ruleset

{ul
 {- [input]: Parameters for DeleteRepositoryRuleset}} *)
let delete_repository_ruleset ~(input : Types.delete_repository_ruleset_input)
    (sel : ('a, Types.delete_repository_ruleset_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteRepositoryRuleset" "DeleteRepositoryRulesetPayload"
    Field.named
    ~args:
      [ Field.arg "input" "DeleteRepositoryRulesetInput!" Input.jsont input ]
    sel

(** Deletes a user list.

{ul
 {- [input]: Parameters for DeleteUserList}} *)
let delete_user_list ~(input : Types.delete_user_list_input)
    (sel : ('a, Types.delete_user_list_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteUserList" "DeleteUserListPayload" Field.named
    ~args:[ Field.arg "input" "DeleteUserListInput!" Input.jsont input ]
    sel

(** Deletes a verifiable domain.

{ul
 {- [input]: Parameters for DeleteVerifiableDomain}} *)
let delete_verifiable_domain ~(input : Types.delete_verifiable_domain_input)
    (sel : ('a, Types.delete_verifiable_domain_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "deleteVerifiableDomain" "DeleteVerifiableDomainPayload" Field.named
    ~args:[ Field.arg "input" "DeleteVerifiableDomainInput!" Input.jsont input ]
    sel

(** Remove a pull request from the merge queue.

{ul
 {- [input]: Parameters for DequeuePullRequest}} *)
let dequeue_pull_request ~(input : Types.dequeue_pull_request_input)
    (sel : ('a, Types.dequeue_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "dequeuePullRequest" "DequeuePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "DequeuePullRequestInput!" Input.jsont input ]
    sel

(** Disable auto merge on the given pull request

{ul
 {- [input]: Parameters for DisablePullRequestAutoMerge}} *)
let disable_pull_request_auto_merge
    ~(input : Types.disable_pull_request_auto_merge_input)
    (sel : ('a, Types.disable_pull_request_auto_merge_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "disablePullRequestAutoMerge" "DisablePullRequestAutoMergePayload"
    Field.named
    ~args:
      [
        Field.arg "input" "DisablePullRequestAutoMergeInput!" Input.jsont input;
      ]
    sel

(** Dismisses an approved or rejected pull request review.

{ul
 {- [input]: Parameters for DismissPullRequestReview}} *)
let dismiss_pull_request_review
    ~(input : Types.dismiss_pull_request_review_input)
    (sel : ('a, Types.dismiss_pull_request_review_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "dismissPullRequestReview" "DismissPullRequestReviewPayload"
    Field.named
    ~args:
      [ Field.arg "input" "DismissPullRequestReviewInput!" Input.jsont input ]
    sel

(** Dismisses the Dependabot alert.

{ul
 {- [input]: Parameters for DismissRepositoryVulnerabilityAlert}} *)
let dismiss_repository_vulnerability_alert
    ~(input : Types.dismiss_repository_vulnerability_alert_input)
    (sel :
      ('a, Types.dismiss_repository_vulnerability_alert_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "dismissRepositoryVulnerabilityAlert"
    "DismissRepositoryVulnerabilityAlertPayload" Field.named
    ~args:
      [
        Field.arg "input" "DismissRepositoryVulnerabilityAlertInput!"
          Input.jsont input;
      ]
    sel

(** Enable the default auto-merge on a pull request.

{ul
 {- [input]: Parameters for EnablePullRequestAutoMerge}} *)
let enable_pull_request_auto_merge
    ~(input : Types.enable_pull_request_auto_merge_input)
    (sel : ('a, Types.enable_pull_request_auto_merge_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "enablePullRequestAutoMerge" "EnablePullRequestAutoMergePayload"
    Field.named
    ~args:
      [ Field.arg "input" "EnablePullRequestAutoMergeInput!" Input.jsont input ]
    sel

(** Add a pull request to the merge queue.

{ul
 {- [input]: Parameters for EnqueuePullRequest}} *)
let enqueue_pull_request ~(input : Types.enqueue_pull_request_input)
    (sel : ('a, Types.enqueue_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "enqueuePullRequest" "EnqueuePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "EnqueuePullRequestInput!" Input.jsont input ]
    sel

(** Follow an organization.

{ul
 {- [input]: Parameters for FollowOrganization}} *)
let follow_organization ~(input : Types.follow_organization_input)
    (sel : ('a, Types.follow_organization_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "followOrganization" "FollowOrganizationPayload" Field.named
    ~args:[ Field.arg "input" "FollowOrganizationInput!" Input.jsont input ]
    sel

(** Follow a user.

{ul
 {- [input]: Parameters for FollowUser}} *)
let follow_user ~(input : Types.follow_user_input)
    (sel : ('a, Types.follow_user_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "followUser" "FollowUserPayload" Field.named
    ~args:[ Field.arg "input" "FollowUserInput!" Input.jsont input ]
    sel

(** Grant the migrator role to a user for all organizations under an enterprise account.

{ul
 {- [input]: Parameters for GrantEnterpriseOrganizationsMigratorRole}} *)
let grant_enterprise_organizations_migrator_role
    ~(input : Types.grant_enterprise_organizations_migrator_role_input)
    (sel :
      ( 'a,
        Types.grant_enterprise_organizations_migrator_role_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "grantEnterpriseOrganizationsMigratorRole"
    "GrantEnterpriseOrganizationsMigratorRolePayload" Field.named
    ~args:
      [
        Field.arg "input" "GrantEnterpriseOrganizationsMigratorRoleInput!"
          Input.jsont input;
      ]
    sel

(** Grant the migrator role to a user or a team.

{ul
 {- [input]: Parameters for GrantMigratorRole}} *)
let grant_migrator_role ~(input : Types.grant_migrator_role_input)
    (sel : ('a, Types.grant_migrator_role_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "grantMigratorRole" "GrantMigratorRolePayload" Field.named
    ~args:[ Field.arg "input" "GrantMigratorRoleInput!" Input.jsont input ]
    sel

include (
  struct
    let import_project ~(input : Types.import_project_input)
        (sel : ('a, Types.import_project_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "importProject" "ImportProjectPayload" Field.named
        ~args:[ Field.arg "input" "ImportProjectInput!" Input.jsont input ]
        sel
  end :
    sig
      val import_project :
        input:Types.import_project_input ->
        ('a, Types.import_project_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Creates a new project by importing columns and a list of issues/PRs.

{ul
 {- [input]: Parameters for ImportProject}} *)
    end)

(** Invite someone to become an administrator of the enterprise.

{ul
 {- [input]: Parameters for InviteEnterpriseAdmin}} *)
let invite_enterprise_admin ~(input : Types.invite_enterprise_admin_input)
    (sel : ('a, Types.invite_enterprise_admin_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "inviteEnterpriseAdmin" "InviteEnterpriseAdminPayload" Field.named
    ~args:[ Field.arg "input" "InviteEnterpriseAdminInput!" Input.jsont input ]
    sel

(** Invite someone to become an unaffiliated member of the enterprise.

{ul
 {- [input]: Parameters for InviteEnterpriseMember}} *)
let invite_enterprise_member ~(input : Types.invite_enterprise_member_input)
    (sel : ('a, Types.invite_enterprise_member_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "inviteEnterpriseMember" "InviteEnterpriseMemberPayload" Field.named
    ~args:[ Field.arg "input" "InviteEnterpriseMemberInput!" Input.jsont input ]
    sel

(** Links a project to a repository.

{ul
 {- [input]: Parameters for LinkProjectV2ToRepository}} *)
let link_project_v2_to_repository
    ~(input : Types.link_project_v2_to_repository_input)
    (sel : ('a, Types.link_project_v2_to_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "linkProjectV2ToRepository" "LinkProjectV2ToRepositoryPayload"
    Field.named
    ~args:
      [ Field.arg "input" "LinkProjectV2ToRepositoryInput!" Input.jsont input ]
    sel

(** Links a project to a team.

{ul
 {- [input]: Parameters for LinkProjectV2ToTeam}} *)
let link_project_v2_to_team ~(input : Types.link_project_v2_to_team_input)
    (sel : ('a, Types.link_project_v2_to_team_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "linkProjectV2ToTeam" "LinkProjectV2ToTeamPayload" Field.named
    ~args:[ Field.arg "input" "LinkProjectV2ToTeamInput!" Input.jsont input ]
    sel

include (
  struct
    let link_repository_to_project
        ~(input : Types.link_repository_to_project_input)
        (sel : ('a, Types.link_repository_to_project_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "linkRepositoryToProject" "LinkRepositoryToProjectPayload"
        Field.named
        ~args:
          [
            Field.arg "input" "LinkRepositoryToProjectInput!" Input.jsont input;
          ]
        sel
  end :
    sig
      val link_repository_to_project :
        input:Types.link_repository_to_project_input ->
        ('a, Types.link_repository_to_project_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Creates a repository link for a project.

{ul
 {- [input]: Parameters for LinkRepositoryToProject}} *)
    end)

(** Lock a lockable object

{ul
 {- [input]: Parameters for LockLockable}} *)
let lock_lockable ~(input : Types.lock_lockable_input)
    (sel : ('a, Types.lock_lockable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "lockLockable" "LockLockablePayload" Field.named
    ~args:[ Field.arg "input" "LockLockableInput!" Input.jsont input ]
    sel

(** Mark a discussion comment as the chosen answer for discussions in an answerable category.

{ul
 {- [input]: Parameters for MarkDiscussionCommentAsAnswer}} *)
let mark_discussion_comment_as_answer
    ~(input : Types.mark_discussion_comment_as_answer_input)
    (sel : ('a, Types.mark_discussion_comment_as_answer_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "markDiscussionCommentAsAnswer"
    "MarkDiscussionCommentAsAnswerPayload" Field.named
    ~args:
      [
        Field.arg "input" "MarkDiscussionCommentAsAnswerInput!" Input.jsont
          input;
      ]
    sel

(** Mark a pull request file as viewed

{ul
 {- [input]: Parameters for MarkFileAsViewed}} *)
let mark_file_as_viewed ~(input : Types.mark_file_as_viewed_input)
    (sel : ('a, Types.mark_file_as_viewed_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "markFileAsViewed" "MarkFileAsViewedPayload" Field.named
    ~args:[ Field.arg "input" "MarkFileAsViewedInput!" Input.jsont input ]
    sel

(** Mark a project as a template. Note that only projects which are owned by an Organization can be marked as a template.

{ul
 {- [input]: Parameters for MarkProjectV2AsTemplate}} *)
let mark_project_v2_as_template
    ~(input : Types.mark_project_v2_as_template_input)
    (sel : ('a, Types.mark_project_v2_as_template_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "markProjectV2AsTemplate" "MarkProjectV2AsTemplatePayload"
    Field.named
    ~args:
      [ Field.arg "input" "MarkProjectV2AsTemplateInput!" Input.jsont input ]
    sel

(** Marks a pull request ready for review.

{ul
 {- [input]: Parameters for MarkPullRequestReadyForReview}} *)
let mark_pull_request_ready_for_review
    ~(input : Types.mark_pull_request_ready_for_review_input)
    (sel : ('a, Types.mark_pull_request_ready_for_review_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "markPullRequestReadyForReview"
    "MarkPullRequestReadyForReviewPayload" Field.named
    ~args:
      [
        Field.arg "input" "MarkPullRequestReadyForReviewInput!" Input.jsont
          input;
      ]
    sel

(** Merge a head into a branch.

{ul
 {- [input]: Parameters for MergeBranch}} *)
let merge_branch ~(input : Types.merge_branch_input)
    (sel : ('a, Types.merge_branch_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "mergeBranch" "MergeBranchPayload" Field.named
    ~args:[ Field.arg "input" "MergeBranchInput!" Input.jsont input ]
    sel

(** Merge a pull request.

{b Note:} We recommend using the asynchronous merge REST API instead. This mutation does not support stacked pull requests.

{ul
 {- [input]: Parameters for MergePullRequest}} *)
let merge_pull_request ~(input : Types.merge_pull_request_input)
    (sel : ('a, Types.merge_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "mergePullRequest" "MergePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "MergePullRequestInput!" Input.jsont input ]
    sel

(** Minimizes a comment on an Issue, Commit, Pull Request, or Gist

{ul
 {- [input]: Parameters for MinimizeComment}} *)
let minimize_comment ~(input : Types.minimize_comment_input)
    (sel : ('a, Types.minimize_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "minimizeComment" "MinimizeCommentPayload" Field.named
    ~args:[ Field.arg "input" "MinimizeCommentInput!" Input.jsont input ]
    sel

include (
  struct
    let move_project_card ~(input : Types.move_project_card_input)
        (sel : ('a, Types.move_project_card_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "moveProjectCard" "MoveProjectCardPayload" Field.named
        ~args:[ Field.arg "input" "MoveProjectCardInput!" Input.jsont input ]
        sel
  end :
    sig
      val move_project_card :
        input:Types.move_project_card_input ->
        ('a, Types.move_project_card_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Moves a project card to another place.

{ul
 {- [input]: Parameters for MoveProjectCard}} *)
    end)

include (
  struct
    let move_project_column ~(input : Types.move_project_column_input)
        (sel : ('a, Types.move_project_column_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "moveProjectColumn" "MoveProjectColumnPayload" Field.named
        ~args:[ Field.arg "input" "MoveProjectColumnInput!" Input.jsont input ]
        sel
  end :
    sig
      val move_project_column :
        input:Types.move_project_column_input ->
        ('a, Types.move_project_column_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Moves a project column to another place.

{ul
 {- [input]: Parameters for MoveProjectColumn}} *)
    end)

(** Pin an environment to a repository

{ul
 {- [input]: Parameters for PinEnvironment}} *)
let pin_environment ~(input : Types.pin_environment_input)
    (sel : ('a, Types.pin_environment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "pinEnvironment" "PinEnvironmentPayload" Field.named
    ~args:[ Field.arg "input" "PinEnvironmentInput!" Input.jsont input ]
    sel

(** Pin an issue to a repository

{ul
 {- [input]: Parameters for PinIssue}} *)
let pin_issue ~(input : Types.pin_issue_input)
    (sel : ('a, Types.pin_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "pinIssue" "PinIssuePayload" Field.named
    ~args:[ Field.arg "input" "PinIssueInput!" Input.jsont input ]
    sel

(** Pins an Issue Comment.

{ul
 {- [input]: Parameters for PinIssueComment}} *)
let pin_issue_comment ~(input : Types.pin_issue_comment_input)
    (sel : ('a, Types.pin_issue_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "pinIssueComment" "PinIssueCommentPayload" Field.named
    ~args:[ Field.arg "input" "PinIssueCommentInput!" Input.jsont input ]
    sel

(** Promote a repository custom property to the enterprise level.

{ul
 {- [input]: Parameters for PromoteRepositoryCustomProperty}} *)
let promote_repository_custom_property
    ~(input : Types.promote_repository_custom_property_input)
    (sel : ('a, Types.promote_repository_custom_property_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "promoteRepositoryCustomProperty"
    "PromoteRepositoryCustomPropertyPayload" Field.named
    ~args:
      [
        Field.arg "input" "PromoteRepositoryCustomPropertyInput!" Input.jsont
          input;
      ]
    sel

(** Publish an existing sponsorship tier that is currently still a draft to a GitHub Sponsors profile.

{ul
 {- [input]: Parameters for PublishSponsorsTier}} *)
let publish_sponsors_tier ~(input : Types.publish_sponsors_tier_input)
    (sel : ('a, Types.publish_sponsors_tier_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "publishSponsorsTier" "PublishSponsorsTierPayload" Field.named
    ~args:[ Field.arg "input" "PublishSponsorsTierInput!" Input.jsont input ]
    sel

(** Regenerates the identity provider recovery codes for an enterprise

{ul
 {- [input]: Parameters for RegenerateEnterpriseIdentityProviderRecoveryCodes}} *)
let regenerate_enterprise_identity_provider_recovery_codes
    ~(input :
       Types.regenerate_enterprise_identity_provider_recovery_codes_input)
    (sel :
      ( 'a,
        Types.regenerate_enterprise_identity_provider_recovery_codes_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "regenerateEnterpriseIdentityProviderRecoveryCodes"
    "RegenerateEnterpriseIdentityProviderRecoveryCodesPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "RegenerateEnterpriseIdentityProviderRecoveryCodesInput!" Input.jsont
          input;
      ]
    sel

(** Regenerates a verifiable domain's verification token.

{ul
 {- [input]: Parameters for RegenerateVerifiableDomainToken}} *)
let regenerate_verifiable_domain_token
    ~(input : Types.regenerate_verifiable_domain_token_input)
    (sel : ('a, Types.regenerate_verifiable_domain_token_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "regenerateVerifiableDomainToken"
    "RegenerateVerifiableDomainTokenPayload" Field.named
    ~args:
      [
        Field.arg "input" "RegenerateVerifiableDomainTokenInput!" Input.jsont
          input;
      ]
    sel

(** Reject all pending deployments under one or more environments

{ul
 {- [input]: Parameters for RejectDeployments}} *)
let reject_deployments ~(input : Types.reject_deployments_input)
    (sel : ('a, Types.reject_deployments_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "rejectDeployments" "RejectDeploymentsPayload" Field.named
    ~args:[ Field.arg "input" "RejectDeploymentsInput!" Input.jsont input ]
    sel

(** Rejects a batch of pending issue suggestions on an issue atomically.

{ul
 {- [input]: Parameters for RejectPendingIssueSuggestions}} *)
let reject_pending_issue_suggestions
    ~(input : Types.reject_pending_issue_suggestions_input)
    (sel : ('a, Types.reject_pending_issue_suggestions_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "rejectPendingIssueSuggestions"
    "RejectPendingIssueSuggestionsPayload" Field.named
    ~args:
      [
        Field.arg "input" "RejectPendingIssueSuggestionsInput!" Input.jsont
          input;
      ]
    sel

(** Removes assignees from an assignable object.

{ul
 {- [input]: Parameters for RemoveAssigneesFromAssignable}} *)
let remove_assignees_from_assignable
    ~(input : Types.remove_assignees_from_assignable_input)
    (sel : ('a, Types.remove_assignees_from_assignable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeAssigneesFromAssignable"
    "RemoveAssigneesFromAssignablePayload" Field.named
    ~args:
      [
        Field.arg "input" "RemoveAssigneesFromAssignableInput!" Input.jsont
          input;
      ]
    sel

(** Removes a 'blocked by' relationship from an issue.

{ul
 {- [input]: Parameters for RemoveBlockedBy}} *)
let remove_blocked_by ~(input : Types.remove_blocked_by_input)
    (sel : ('a, Types.remove_blocked_by_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeBlockedBy" "RemoveBlockedByPayload" Field.named
    ~args:[ Field.arg "input" "RemoveBlockedByInput!" Input.jsont input ]
    sel

(** Removes one or more manually linked pull requests from an issue. Auto-detected closing references from pull request body keywords are not removed; edit the pull request body instead.

{ul
 {- [input]: Parameters for RemoveCloseIssueReferences}} *)
let remove_close_issue_references
    ~(input : Types.remove_close_issue_references_input)
    (sel : ('a, Types.remove_close_issue_references_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeCloseIssueReferences" "RemoveCloseIssueReferencesPayload"
    Field.named
    ~args:
      [ Field.arg "input" "RemoveCloseIssueReferencesInput!" Input.jsont input ]
    sel

(** Removes an administrator from the enterprise.

{ul
 {- [input]: Parameters for RemoveEnterpriseAdmin}} *)
let remove_enterprise_admin ~(input : Types.remove_enterprise_admin_input)
    (sel : ('a, Types.remove_enterprise_admin_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeEnterpriseAdmin" "RemoveEnterpriseAdminPayload" Field.named
    ~args:[ Field.arg "input" "RemoveEnterpriseAdminInput!" Input.jsont input ]
    sel

(** Removes the identity provider from an enterprise. Owners of enterprises both with and without Enterprise Managed Users may use this mutation.

{ul
 {- [input]: Parameters for RemoveEnterpriseIdentityProvider}} *)
let remove_enterprise_identity_provider
    ~(input : Types.remove_enterprise_identity_provider_input)
    (sel : ('a, Types.remove_enterprise_identity_provider_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "removeEnterpriseIdentityProvider"
    "RemoveEnterpriseIdentityProviderPayload" Field.named
    ~args:
      [
        Field.arg "input" "RemoveEnterpriseIdentityProviderInput!" Input.jsont
          input;
      ]
    sel

(** Completely removes a user from the enterprise asynchronously.

{ul
 {- [input]: Parameters for RemoveEnterpriseMember}} *)
let remove_enterprise_member ~(input : Types.remove_enterprise_member_input)
    (sel : ('a, Types.remove_enterprise_member_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeEnterpriseMember" "RemoveEnterpriseMemberPayload" Field.named
    ~args:[ Field.arg "input" "RemoveEnterpriseMemberInput!" Input.jsont input ]
    sel

(** Removes an organization from the enterprise

{ul
 {- [input]: Parameters for RemoveEnterpriseOrganization}} *)
let remove_enterprise_organization
    ~(input : Types.remove_enterprise_organization_input)
    (sel : ('a, Types.remove_enterprise_organization_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeEnterpriseOrganization" "RemoveEnterpriseOrganizationPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "RemoveEnterpriseOrganizationInput!" Input.jsont input;
      ]
    sel

(** Removes a support entitlement from an enterprise member.

{ul
 {- [input]: Parameters for RemoveEnterpriseSupportEntitlement}} *)
let remove_enterprise_support_entitlement
    ~(input : Types.remove_enterprise_support_entitlement_input)
    (sel :
      ('a, Types.remove_enterprise_support_entitlement_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeEnterpriseSupportEntitlement"
    "RemoveEnterpriseSupportEntitlementPayload" Field.named
    ~args:
      [
        Field.arg "input" "RemoveEnterpriseSupportEntitlementInput!" Input.jsont
          input;
      ]
    sel

(** Removes labels from a Labelable object.

{ul
 {- [input]: Parameters for RemoveLabelsFromLabelable}} *)
let remove_labels_from_labelable
    ~(input : Types.remove_labels_from_labelable_input)
    (sel : ('a, Types.remove_labels_from_labelable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeLabelsFromLabelable" "RemoveLabelsFromLabelablePayload"
    Field.named
    ~args:
      [ Field.arg "input" "RemoveLabelsFromLabelableInput!" Input.jsont input ]
    sel

(** Removes outside collaborator from all repositories in an organization.

{ul
 {- [input]: Parameters for RemoveOutsideCollaborator}} *)
let remove_outside_collaborator
    ~(input : Types.remove_outside_collaborator_input)
    (sel : ('a, Types.remove_outside_collaborator_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeOutsideCollaborator" "RemoveOutsideCollaboratorPayload"
    Field.named
    ~args:
      [ Field.arg "input" "RemoveOutsideCollaboratorInput!" Input.jsont input ]
    sel

(** Remove users from the pull request creation cap bypass list. Only users with maintainer permissions can manage the bypass list.

{ul
 {- [input]: Parameters for RemovePullRequestCreationCapBypassUsers}} *)
let remove_pull_request_creation_cap_bypass_users
    ~(input : Types.remove_pull_request_creation_cap_bypass_users_input)
    (sel :
      ( 'a,
        Types.remove_pull_request_creation_cap_bypass_users_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "removePullRequestCreationCapBypassUsers"
    "RemovePullRequestCreationCapBypassUsersPayload" Field.named
    ~args:
      [
        Field.arg "input" "RemovePullRequestCreationCapBypassUsersInput!"
          Input.jsont input;
      ]
    sel

(** Removes a reaction from a subject.

{ul
 {- [input]: Parameters for RemoveReaction}} *)
let remove_reaction ~(input : Types.remove_reaction_input)
    (sel : ('a, Types.remove_reaction_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeReaction" "RemoveReactionPayload" Field.named
    ~args:[ Field.arg "input" "RemoveReactionInput!" Input.jsont input ]
    sel

(** Removes a 'relates to' relationship between two issues.

{ul
 {- [input]: Parameters for RemoveRelatesTo}} *)
let remove_relates_to ~(input : Types.remove_relates_to_input)
    (sel : ('a, Types.remove_relates_to_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeRelatesTo" "RemoveRelatesToPayload" Field.named
    ~args:[ Field.arg "input" "RemoveRelatesToInput!" Input.jsont input ]
    sel

(** Removes a star from a Starrable.

{ul
 {- [input]: Parameters for RemoveStar}} *)
let remove_star ~(input : Types.remove_star_input)
    (sel : ('a, Types.remove_star_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeStar" "RemoveStarPayload" Field.named
    ~args:[ Field.arg "input" "RemoveStarInput!" Input.jsont input ]
    sel

(** Removes a sub-issue from a given issue

{ul
 {- [input]: Parameters for RemoveSubIssue}} *)
let remove_sub_issue ~(input : Types.remove_sub_issue_input)
    (sel : ('a, Types.remove_sub_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeSubIssue" "RemoveSubIssuePayload" Field.named
    ~args:[ Field.arg "input" "RemoveSubIssueInput!" Input.jsont input ]
    sel

(** Remove an upvote to a discussion or discussion comment.

{ul
 {- [input]: Parameters for RemoveUpvote}} *)
let remove_upvote ~(input : Types.remove_upvote_input)
    (sel : ('a, Types.remove_upvote_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "removeUpvote" "RemoveUpvotePayload" Field.named
    ~args:[ Field.arg "input" "RemoveUpvoteInput!" Input.jsont input ]
    sel

(** Reopen a discussion.

{ul
 {- [input]: Parameters for ReopenDiscussion}} *)
let reopen_discussion ~(input : Types.reopen_discussion_input)
    (sel : ('a, Types.reopen_discussion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "reopenDiscussion" "ReopenDiscussionPayload" Field.named
    ~args:[ Field.arg "input" "ReopenDiscussionInput!" Input.jsont input ]
    sel

(** Reopen a issue.

{ul
 {- [input]: Parameters for ReopenIssue}} *)
let reopen_issue ~(input : Types.reopen_issue_input)
    (sel : ('a, Types.reopen_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "reopenIssue" "ReopenIssuePayload" Field.named
    ~args:[ Field.arg "input" "ReopenIssueInput!" Input.jsont input ]
    sel

(** Reopen a pull request.

{ul
 {- [input]: Parameters for ReopenPullRequest}} *)
let reopen_pull_request ~(input : Types.reopen_pull_request_input)
    (sel : ('a, Types.reopen_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "reopenPullRequest" "ReopenPullRequestPayload" Field.named
    ~args:[ Field.arg "input" "ReopenPullRequestInput!" Input.jsont input ]
    sel

(** Reorder a pinned repository environment

{ul
 {- [input]: Parameters for ReorderEnvironment}} *)
let reorder_environment ~(input : Types.reorder_environment_input)
    (sel : ('a, Types.reorder_environment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "reorderEnvironment" "ReorderEnvironmentPayload" Field.named
    ~args:[ Field.arg "input" "ReorderEnvironmentInput!" Input.jsont input ]
    sel

(** Replaces all actors for assignable object.

{ul
 {- [input]: Parameters for ReplaceActorsForAssignable}} *)
let replace_actors_for_assignable
    ~(input : Types.replace_actors_for_assignable_input)
    (sel : ('a, Types.replace_actors_for_assignable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "replaceActorsForAssignable" "ReplaceActorsForAssignablePayload"
    Field.named
    ~args:
      [ Field.arg "input" "ReplaceActorsForAssignableInput!" Input.jsont input ]
    sel

(** Reprioritizes a sub-issue to a different position in the parent list.

{ul
 {- [input]: Parameters for ReprioritizeSubIssue}} *)
let reprioritize_sub_issue ~(input : Types.reprioritize_sub_issue_input)
    (sel : ('a, Types.reprioritize_sub_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "reprioritizeSubIssue" "ReprioritizeSubIssuePayload" Field.named
    ~args:[ Field.arg "input" "ReprioritizeSubIssueInput!" Input.jsont input ]
    sel

(** Requests a Copilot code review.

Every call attempts to advance the Copilot code review lifecycle for the pull request: if no Copilot review has been requested yet, an initial request is created; if the most recent Copilot review has already completed, a new request is created automatically to continue the lifecycle. If a Copilot code review request is already pending, no new request is created and [failureReason] is [REQUEST_CONFLICT].

{ul
 {- [input]: Parameters for RequestCopilotCodeReview}} *)
let request_copilot_code_review
    ~(input : Types.request_copilot_code_review_input)
    (sel : ('a, Types.request_copilot_code_review_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "requestCopilotCodeReview" "RequestCopilotCodeReviewPayload"
    Field.named
    ~args:
      [ Field.arg "input" "RequestCopilotCodeReviewInput!" Input.jsont input ]
    sel

(** Set review requests on a pull request.

{ul
 {- [input]: Parameters for RequestReviews}} *)
let request_reviews ~(input : Types.request_reviews_input)
    (sel : ('a, Types.request_reviews_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "requestReviews" "RequestReviewsPayload" Field.named
    ~args:[ Field.arg "input" "RequestReviewsInput!" Input.jsont input ]
    sel

(** Set review requests on a pull request using login strings instead of IDs.

{ul
 {- [input]: Parameters for RequestReviewsByLogin}} *)
let request_reviews_by_login ~(input : Types.request_reviews_by_login_input)
    (sel : ('a, Types.request_reviews_by_login_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "requestReviewsByLogin" "RequestReviewsByLoginPayload" Field.named
    ~args:[ Field.arg "input" "RequestReviewsByLoginInput!" Input.jsont input ]
    sel

(** Rerequests an existing check suite.

{ul
 {- [input]: Parameters for RerequestCheckSuite}} *)
let rerequest_check_suite ~(input : Types.rerequest_check_suite_input)
    (sel : ('a, Types.rerequest_check_suite_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "rerequestCheckSuite" "RerequestCheckSuitePayload" Field.named
    ~args:[ Field.arg "input" "RerequestCheckSuiteInput!" Input.jsont input ]
    sel

(** Rerequest reviews on a pull request.

{ul
 {- [input]: Parameters for RerequestReviews}} *)
let rerequest_reviews ~(input : Types.rerequest_reviews_input)
    (sel : ('a, Types.rerequest_reviews_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "rerequestReviews" "RerequestReviewsPayload" Field.named
    ~args:[ Field.arg "input" "RerequestReviewsInput!" Input.jsont input ]
    sel

(** Marks a review thread as resolved.

{ul
 {- [input]: Parameters for ResolveReviewThread}} *)
let resolve_review_thread ~(input : Types.resolve_review_thread_input)
    (sel : ('a, Types.resolve_review_thread_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "resolveReviewThread" "ResolveReviewThreadPayload" Field.named
    ~args:[ Field.arg "input" "ResolveReviewThreadInput!" Input.jsont input ]
    sel

(** Retire a published payment tier from your GitHub Sponsors profile so it cannot be used to start new sponsorships.

{ul
 {- [input]: Parameters for RetireSponsorsTier}} *)
let retire_sponsors_tier ~(input : Types.retire_sponsors_tier_input)
    (sel : ('a, Types.retire_sponsors_tier_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "retireSponsorsTier" "RetireSponsorsTierPayload" Field.named
    ~args:[ Field.arg "input" "RetireSponsorsTierInput!" Input.jsont input ]
    sel

(** Create a pull request that reverts the changes from a merged pull request.

{ul
 {- [input]: Parameters for RevertPullRequest}} *)
let revert_pull_request ~(input : Types.revert_pull_request_input)
    (sel : ('a, Types.revert_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "revertPullRequest" "RevertPullRequestPayload" Field.named
    ~args:[ Field.arg "input" "RevertPullRequestInput!" Input.jsont input ]
    sel

(** Revoke the migrator role to a user for all organizations under an enterprise account.

{ul
 {- [input]: Parameters for RevokeEnterpriseOrganizationsMigratorRole}} *)
let revoke_enterprise_organizations_migrator_role
    ~(input : Types.revoke_enterprise_organizations_migrator_role_input)
    (sel :
      ( 'a,
        Types.revoke_enterprise_organizations_migrator_role_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "revokeEnterpriseOrganizationsMigratorRole"
    "RevokeEnterpriseOrganizationsMigratorRolePayload" Field.named
    ~args:
      [
        Field.arg "input" "RevokeEnterpriseOrganizationsMigratorRoleInput!"
          Input.jsont input;
      ]
    sel

(** Revoke the migrator role from a user or a team.

{ul
 {- [input]: Parameters for RevokeMigratorRole}} *)
let revoke_migrator_role ~(input : Types.revoke_migrator_role_input)
    (sel : ('a, Types.revoke_migrator_role_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "revokeMigratorRole" "RevokeMigratorRolePayload" Field.named
    ~args:[ Field.arg "input" "RevokeMigratorRoleInput!" Input.jsont input ]
    sel

(** Creates or updates the identity provider for an enterprise.

{ul
 {- [input]: Parameters for SetEnterpriseIdentityProvider}} *)
let set_enterprise_identity_provider
    ~(input : Types.set_enterprise_identity_provider_input)
    (sel : ('a, Types.set_enterprise_identity_provider_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "setEnterpriseIdentityProvider"
    "SetEnterpriseIdentityProviderPayload" Field.named
    ~args:
      [
        Field.arg "input" "SetEnterpriseIdentityProviderInput!" Input.jsont
          input;
      ]
    sel

(** Sets the value of an IssueFieldValue.

{ul
 {- [input]: Parameters for SetIssueFieldValue}} *)
let set_issue_field_value ~(input : Types.set_issue_field_value_input)
    (sel : ('a, Types.set_issue_field_value_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "setIssueFieldValue" "SetIssueFieldValuePayload" Field.named
    ~args:[ Field.arg "input" "SetIssueFieldValueInput!" Input.jsont input ]
    sel

(** Sets the status of an issue, closing or reopening it when the status calls for it. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet.

{ul
 {- [input]: Parameters for SetIssueStatus}} *)
let set_issue_status ~(input : Types.set_issue_status_input)
    (sel : ('a, Types.set_issue_status_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "setIssueStatus" "SetIssueStatusPayload" Field.named
    ~args:[ Field.arg "input" "SetIssueStatusInput!" Input.jsont input ]
    sel

(** Set an organization level interaction limit for an organization's public repositories.

{ul
 {- [input]: Parameters for SetOrganizationInteractionLimit}} *)
let set_organization_interaction_limit
    ~(input : Types.set_organization_interaction_limit_input)
    (sel : ('a, Types.set_organization_interaction_limit_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "setOrganizationInteractionLimit"
    "SetOrganizationInteractionLimitPayload" Field.named
    ~args:
      [
        Field.arg "input" "SetOrganizationInteractionLimitInput!" Input.jsont
          input;
      ]
    sel

(** Set repository custom property values for a repository.

{ul
 {- [input]: Parameters for SetRepositoryCustomPropertyValues}} *)
let set_repository_custom_property_values
    ~(input : Types.set_repository_custom_property_values_input)
    (sel :
      ('a, Types.set_repository_custom_property_values_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "setRepositoryCustomPropertyValues"
    "SetRepositoryCustomPropertyValuesPayload" Field.named
    ~args:
      [
        Field.arg "input" "SetRepositoryCustomPropertyValuesInput!" Input.jsont
          input;
      ]
    sel

(** Sets an interaction limit setting for a repository.

{ul
 {- [input]: Parameters for SetRepositoryInteractionLimit}} *)
let set_repository_interaction_limit
    ~(input : Types.set_repository_interaction_limit_input)
    (sel : ('a, Types.set_repository_interaction_limit_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "setRepositoryInteractionLimit"
    "SetRepositoryInteractionLimitPayload" Field.named
    ~args:
      [
        Field.arg "input" "SetRepositoryInteractionLimitInput!" Input.jsont
          input;
      ]
    sel

(** Set a user level interaction limit for an user's public repositories.

{ul
 {- [input]: Parameters for SetUserInteractionLimit}} *)
let set_user_interaction_limit ~(input : Types.set_user_interaction_limit_input)
    (sel : ('a, Types.set_user_interaction_limit_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "setUserInteractionLimit" "SetUserInteractionLimitPayload"
    Field.named
    ~args:
      [ Field.arg "input" "SetUserInteractionLimitInput!" Input.jsont input ]
    sel

(** Starts a GitHub Enterprise Importer organization migration.

{ul
 {- [input]: Parameters for StartOrganizationMigration}} *)
let start_organization_migration
    ~(input : Types.start_organization_migration_input)
    (sel : ('a, Types.start_organization_migration_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "startOrganizationMigration" "StartOrganizationMigrationPayload"
    Field.named
    ~args:
      [ Field.arg "input" "StartOrganizationMigrationInput!" Input.jsont input ]
    sel

(** Starts a GitHub Enterprise Importer (GEI) repository migration.

{ul
 {- [input]: Parameters for StartRepositoryMigration}} *)
let start_repository_migration ~(input : Types.start_repository_migration_input)
    (sel : ('a, Types.start_repository_migration_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "startRepositoryMigration" "StartRepositoryMigrationPayload"
    Field.named
    ~args:
      [ Field.arg "input" "StartRepositoryMigrationInput!" Input.jsont input ]
    sel

(** Submits a pending pull request review.

{ul
 {- [input]: Parameters for SubmitPullRequestReview}} *)
let submit_pull_request_review ~(input : Types.submit_pull_request_review_input)
    (sel : ('a, Types.submit_pull_request_review_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "submitPullRequestReview" "SubmitPullRequestReviewPayload"
    Field.named
    ~args:
      [ Field.arg "input" "SubmitPullRequestReviewInput!" Input.jsont input ]
    sel

(** Transfer an organization from one enterprise to another enterprise.

{ul
 {- [input]: Parameters for TransferEnterpriseOrganization}} *)
let transfer_enterprise_organization
    ~(input : Types.transfer_enterprise_organization_input)
    (sel : ('a, Types.transfer_enterprise_organization_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "transferEnterpriseOrganization"
    "TransferEnterpriseOrganizationPayload" Field.named
    ~args:
      [
        Field.arg "input" "TransferEnterpriseOrganizationInput!" Input.jsont
          input;
      ]
    sel

(** Transfer an issue to a different repository

{ul
 {- [input]: Parameters for TransferIssue}} *)
let transfer_issue ~(input : Types.transfer_issue_input)
    (sel : ('a, Types.transfer_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "transferIssue" "TransferIssuePayload" Field.named
    ~args:[ Field.arg "input" "TransferIssueInput!" Input.jsont input ]
    sel

(** Unarchives a ProjectV2Item

{ul
 {- [input]: Parameters for UnarchiveProjectV2Item}} *)
let unarchive_project_v2_item ~(input : Types.unarchive_project_v2_item_input)
    (sel : ('a, Types.unarchive_project_v2_item_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unarchiveProjectV2Item" "UnarchiveProjectV2ItemPayload" Field.named
    ~args:[ Field.arg "input" "UnarchiveProjectV2ItemInput!" Input.jsont input ]
    sel

(** Unarchive a pull request. Removes the archived flag from the pull request. Does not automatically reopen or unlock the pull request. Users with the triage role or higher can unarchive pull requests.

{ul
 {- [input]: Parameters for UnarchivePullRequest}} *)
let unarchive_pull_request ~(input : Types.unarchive_pull_request_input)
    (sel : ('a, Types.unarchive_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unarchivePullRequest" "UnarchivePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "UnarchivePullRequestInput!" Input.jsont input ]
    sel

(** Unarchives a repository.

{ul
 {- [input]: Parameters for UnarchiveRepository}} *)
let unarchive_repository ~(input : Types.unarchive_repository_input)
    (sel : ('a, Types.unarchive_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unarchiveRepository" "UnarchiveRepositoryPayload" Field.named
    ~args:[ Field.arg "input" "UnarchiveRepositoryInput!" Input.jsont input ]
    sel

(** Unfollow an organization.

{ul
 {- [input]: Parameters for UnfollowOrganization}} *)
let unfollow_organization ~(input : Types.unfollow_organization_input)
    (sel : ('a, Types.unfollow_organization_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unfollowOrganization" "UnfollowOrganizationPayload" Field.named
    ~args:[ Field.arg "input" "UnfollowOrganizationInput!" Input.jsont input ]
    sel

(** Unfollow a user.

{ul
 {- [input]: Parameters for UnfollowUser}} *)
let unfollow_user ~(input : Types.unfollow_user_input)
    (sel : ('a, Types.unfollow_user_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unfollowUser" "UnfollowUserPayload" Field.named
    ~args:[ Field.arg "input" "UnfollowUserInput!" Input.jsont input ]
    sel

(** Unlinks a project from a repository.

{ul
 {- [input]: Parameters for UnlinkProjectV2FromRepository}} *)
let unlink_project_v2_from_repository
    ~(input : Types.unlink_project_v2_from_repository_input)
    (sel : ('a, Types.unlink_project_v2_from_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unlinkProjectV2FromRepository"
    "UnlinkProjectV2FromRepositoryPayload" Field.named
    ~args:
      [
        Field.arg "input" "UnlinkProjectV2FromRepositoryInput!" Input.jsont
          input;
      ]
    sel

(** Unlinks a project to a team.

{ul
 {- [input]: Parameters for UnlinkProjectV2FromTeam}} *)
let unlink_project_v2_from_team
    ~(input : Types.unlink_project_v2_from_team_input)
    (sel : ('a, Types.unlink_project_v2_from_team_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unlinkProjectV2FromTeam" "UnlinkProjectV2FromTeamPayload"
    Field.named
    ~args:
      [ Field.arg "input" "UnlinkProjectV2FromTeamInput!" Input.jsont input ]
    sel

include (
  struct
    let unlink_repository_from_project
        ~(input : Types.unlink_repository_from_project_input)
        (sel : ('a, Types.unlink_repository_from_project_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "unlinkRepositoryFromProject"
        "UnlinkRepositoryFromProjectPayload" Field.named
        ~args:
          [
            Field.arg "input" "UnlinkRepositoryFromProjectInput!" Input.jsont
              input;
          ]
        sel
  end :
    sig
      val unlink_repository_from_project :
        input:Types.unlink_repository_from_project_input ->
        ('a, Types.unlink_repository_from_project_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Deletes a repository link from a project.

{ul
 {- [input]: Parameters for UnlinkRepositoryFromProject}} *)
    end)

(** Unlock a lockable object

{ul
 {- [input]: Parameters for UnlockLockable}} *)
let unlock_lockable ~(input : Types.unlock_lockable_input)
    (sel : ('a, Types.unlock_lockable_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unlockLockable" "UnlockLockablePayload" Field.named
    ~args:[ Field.arg "input" "UnlockLockableInput!" Input.jsont input ]
    sel

(** Unmark a discussion comment as the chosen answer for discussions in an answerable category.

{ul
 {- [input]: Parameters for UnmarkDiscussionCommentAsAnswer}} *)
let unmark_discussion_comment_as_answer
    ~(input : Types.unmark_discussion_comment_as_answer_input)
    (sel : ('a, Types.unmark_discussion_comment_as_answer_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "unmarkDiscussionCommentAsAnswer"
    "UnmarkDiscussionCommentAsAnswerPayload" Field.named
    ~args:
      [
        Field.arg "input" "UnmarkDiscussionCommentAsAnswerInput!" Input.jsont
          input;
      ]
    sel

(** Unmark a pull request file as viewed

{ul
 {- [input]: Parameters for UnmarkFileAsViewed}} *)
let unmark_file_as_viewed ~(input : Types.unmark_file_as_viewed_input)
    (sel : ('a, Types.unmark_file_as_viewed_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unmarkFileAsViewed" "UnmarkFileAsViewedPayload" Field.named
    ~args:[ Field.arg "input" "UnmarkFileAsViewedInput!" Input.jsont input ]
    sel

(** Unmark an issue as a duplicate of another issue.

{ul
 {- [input]: Parameters for UnmarkIssueAsDuplicate}} *)
let unmark_issue_as_duplicate ~(input : Types.unmark_issue_as_duplicate_input)
    (sel : ('a, Types.unmark_issue_as_duplicate_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unmarkIssueAsDuplicate" "UnmarkIssueAsDuplicatePayload" Field.named
    ~args:[ Field.arg "input" "UnmarkIssueAsDuplicateInput!" Input.jsont input ]
    sel

(** Unmark a project as a template.

{ul
 {- [input]: Parameters for UnmarkProjectV2AsTemplate}} *)
let unmark_project_v2_as_template
    ~(input : Types.unmark_project_v2_as_template_input)
    (sel : ('a, Types.unmark_project_v2_as_template_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unmarkProjectV2AsTemplate" "UnmarkProjectV2AsTemplatePayload"
    Field.named
    ~args:
      [ Field.arg "input" "UnmarkProjectV2AsTemplateInput!" Input.jsont input ]
    sel

(** Unminimizes a comment on an Issue, Commit, Pull Request, or Gist

{ul
 {- [input]: Parameters for UnminimizeComment}} *)
let unminimize_comment ~(input : Types.unminimize_comment_input)
    (sel : ('a, Types.unminimize_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unminimizeComment" "UnminimizeCommentPayload" Field.named
    ~args:[ Field.arg "input" "UnminimizeCommentInput!" Input.jsont input ]
    sel

(** Unpin a pinned issue from a repository

{ul
 {- [input]: Parameters for UnpinIssue}} *)
let unpin_issue ~(input : Types.unpin_issue_input)
    (sel : ('a, Types.unpin_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unpinIssue" "UnpinIssuePayload" Field.named
    ~args:[ Field.arg "input" "UnpinIssueInput!" Input.jsont input ]
    sel

(** Unpins an Issue Comment.

{ul
 {- [input]: Parameters for UnpinIssueComment}} *)
let unpin_issue_comment ~(input : Types.unpin_issue_comment_input)
    (sel : ('a, Types.unpin_issue_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unpinIssueComment" "UnpinIssueCommentPayload" Field.named
    ~args:[ Field.arg "input" "UnpinIssueCommentInput!" Input.jsont input ]
    sel

(** Marks a review thread as unresolved.

{ul
 {- [input]: Parameters for UnresolveReviewThread}} *)
let unresolve_review_thread ~(input : Types.unresolve_review_thread_input)
    (sel : ('a, Types.unresolve_review_thread_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "unresolveReviewThread" "UnresolveReviewThreadPayload" Field.named
    ~args:[ Field.arg "input" "UnresolveReviewThreadInput!" Input.jsont input ]
    sel

(** Update a branch protection rule

{ul
 {- [input]: Parameters for UpdateBranchProtectionRule}} *)
let update_branch_protection_rule
    ~(input : Types.update_branch_protection_rule_input)
    (sel : ('a, Types.update_branch_protection_rule_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateBranchProtectionRule" "UpdateBranchProtectionRulePayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdateBranchProtectionRuleInput!" Input.jsont input ]
    sel

(** Update a check run

{ul
 {- [input]: Parameters for UpdateCheckRun}} *)
let update_check_run ~(input : Types.update_check_run_input)
    (sel : ('a, Types.update_check_run_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateCheckRun" "UpdateCheckRunPayload" Field.named
    ~args:[ Field.arg "input" "UpdateCheckRunInput!" Input.jsont input ]
    sel

(** Modifies the settings of an existing check suite

{ul
 {- [input]: Parameters for UpdateCheckSuitePreferences}} *)
let update_check_suite_preferences
    ~(input : Types.update_check_suite_preferences_input)
    (sel : ('a, Types.update_check_suite_preferences_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateCheckSuitePreferences" "UpdateCheckSuitePreferencesPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "UpdateCheckSuitePreferencesInput!" Input.jsont input;
      ]
    sel

(** Update a discussion

{ul
 {- [input]: Parameters for UpdateDiscussion}} *)
let update_discussion ~(input : Types.update_discussion_input)
    (sel : ('a, Types.update_discussion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateDiscussion" "UpdateDiscussionPayload" Field.named
    ~args:[ Field.arg "input" "UpdateDiscussionInput!" Input.jsont input ]
    sel

(** Update the contents of a comment on a Discussion

{ul
 {- [input]: Parameters for UpdateDiscussionComment}} *)
let update_discussion_comment ~(input : Types.update_discussion_comment_input)
    (sel : ('a, Types.update_discussion_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateDiscussionComment" "UpdateDiscussionCommentPayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdateDiscussionCommentInput!" Input.jsont input ]
    sel

(** Updates the role of an enterprise administrator.

{ul
 {- [input]: Parameters for UpdateEnterpriseAdministratorRole}} *)
let update_enterprise_administrator_role
    ~(input : Types.update_enterprise_administrator_role_input)
    (sel : ('a, Types.update_enterprise_administrator_role_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseAdministratorRole"
    "UpdateEnterpriseAdministratorRolePayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseAdministratorRoleInput!" Input.jsont
          input;
      ]
    sel

(** Sets whether private repository forks are enabled for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseAllowPrivateRepositoryForkingSetting}} *)
let update_enterprise_allow_private_repository_forking_setting
    ~(input :
       Types.update_enterprise_allow_private_repository_forking_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_allow_private_repository_forking_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseAllowPrivateRepositoryForkingSetting"
    "UpdateEnterpriseAllowPrivateRepositoryForkingSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseAllowPrivateRepositoryForkingSettingInput!"
          Input.jsont input;
      ]
    sel

(** Updates an enterprise's Copilot code review policy using the existing policy propagation and notification behavior.

{ul
 {- [input]: Parameters for UpdateEnterpriseCopilotCodeReviewPolicy}} *)
let update_enterprise_copilot_code_review_policy
    ~(input : Types.update_enterprise_copilot_code_review_policy_input)
    (sel :
      ( 'a,
        Types.update_enterprise_copilot_code_review_policy_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseCopilotCodeReviewPolicy"
    "UpdateEnterpriseCopilotCodeReviewPolicyPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseCopilotCodeReviewPolicyInput!"
          Input.jsont input;
      ]
    sel

(** Sets the base repository permission for organizations in an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseDefaultRepositoryPermissionSetting}} *)
let update_enterprise_default_repository_permission_setting
    ~(input :
       Types.update_enterprise_default_repository_permission_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_default_repository_permission_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseDefaultRepositoryPermissionSetting"
    "UpdateEnterpriseDefaultRepositoryPermissionSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseDefaultRepositoryPermissionSettingInput!" Input.jsont
          input;
      ]
    sel

(** Sets whether deploy keys are allowed to be created and used for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseDeployKeySetting}} *)
let update_enterprise_deploy_key_setting
    ~(input : Types.update_enterprise_deploy_key_setting_input)
    (sel : ('a, Types.update_enterprise_deploy_key_setting_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseDeployKeySetting"
    "UpdateEnterpriseDeployKeySettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseDeployKeySettingInput!" Input.jsont
          input;
      ]
    sel

(** Sets whether organization members with admin permissions on a repository can change repository visibility.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanChangeRepositoryVisibilitySetting}} *)
let update_enterprise_members_can_change_repository_visibility_setting
    ~(input :
       Types
       .update_enterprise_members_can_change_repository_visibility_setting_input)
    (sel :
      ( 'a,
        Types
        .update_enterprise_members_can_change_repository_visibility_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanChangeRepositoryVisibilitySetting"
    "UpdateEnterpriseMembersCanChangeRepositoryVisibilitySettingPayload"
    Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseMembersCanChangeRepositoryVisibilitySettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets the members can create repositories setting for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanCreateRepositoriesSetting}} *)
let update_enterprise_members_can_create_repositories_setting
    ~(input :
       Types.update_enterprise_members_can_create_repositories_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_members_can_create_repositories_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanCreateRepositoriesSetting"
    "UpdateEnterpriseMembersCanCreateRepositoriesSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseMembersCanCreateRepositoriesSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets the members can delete issues setting for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanDeleteIssuesSetting}} *)
let update_enterprise_members_can_delete_issues_setting
    ~(input : Types.update_enterprise_members_can_delete_issues_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_members_can_delete_issues_setting_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanDeleteIssuesSetting"
    "UpdateEnterpriseMembersCanDeleteIssuesSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseMembersCanDeleteIssuesSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets the members can delete repositories setting for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanDeleteRepositoriesSetting}} *)
let update_enterprise_members_can_delete_repositories_setting
    ~(input :
       Types.update_enterprise_members_can_delete_repositories_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_members_can_delete_repositories_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanDeleteRepositoriesSetting"
    "UpdateEnterpriseMembersCanDeleteRepositoriesSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseMembersCanDeleteRepositoriesSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets whether members can invite collaborators are enabled for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanInviteCollaboratorsSetting}} *)
let update_enterprise_members_can_invite_collaborators_setting
    ~(input :
       Types.update_enterprise_members_can_invite_collaborators_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_members_can_invite_collaborators_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanInviteCollaboratorsSetting"
    "UpdateEnterpriseMembersCanInviteCollaboratorsSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseMembersCanInviteCollaboratorsSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets whether or not an organization owner can make purchases.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanMakePurchasesSetting}} *)
let update_enterprise_members_can_make_purchases_setting
    ~(input : Types.update_enterprise_members_can_make_purchases_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_members_can_make_purchases_setting_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanMakePurchasesSetting"
    "UpdateEnterpriseMembersCanMakePurchasesSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseMembersCanMakePurchasesSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets the members can update protected branches setting for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanUpdateProtectedBranchesSetting}} *)
let update_enterprise_members_can_update_protected_branches_setting
    ~(input :
       Types
       .update_enterprise_members_can_update_protected_branches_setting_input)
    (sel :
      ( 'a,
        Types
        .update_enterprise_members_can_update_protected_branches_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanUpdateProtectedBranchesSetting"
    "UpdateEnterpriseMembersCanUpdateProtectedBranchesSettingPayload"
    Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseMembersCanUpdateProtectedBranchesSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets the members can view dependency insights for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseMembersCanViewDependencyInsightsSetting}} *)
let update_enterprise_members_can_view_dependency_insights_setting
    ~(input :
       Types
       .update_enterprise_members_can_view_dependency_insights_setting_input)
    (sel :
      ( 'a,
        Types
        .update_enterprise_members_can_view_dependency_insights_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseMembersCanViewDependencyInsightsSetting"
    "UpdateEnterpriseMembersCanViewDependencyInsightsSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseMembersCanViewDependencyInsightsSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets whether organization projects are enabled for an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseOrganizationProjectsSetting}} *)
let update_enterprise_organization_projects_setting
    ~(input : Types.update_enterprise_organization_projects_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_organization_projects_setting_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseOrganizationProjectsSetting"
    "UpdateEnterpriseOrganizationProjectsSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseOrganizationProjectsSettingInput!"
          Input.jsont input;
      ]
    sel

(** Updates the role of an enterprise owner with an organization.

{ul
 {- [input]: Parameters for UpdateEnterpriseOwnerOrganizationRole}} *)
let update_enterprise_owner_organization_role
    ~(input : Types.update_enterprise_owner_organization_role_input)
    (sel :
      ('a, Types.update_enterprise_owner_organization_role_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseOwnerOrganizationRole"
    "UpdateEnterpriseOwnerOrganizationRolePayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseOwnerOrganizationRoleInput!"
          Input.jsont input;
      ]
    sel

(** Updates an enterprise's profile.

{ul
 {- [input]: Parameters for UpdateEnterpriseProfile}} *)
let update_enterprise_profile ~(input : Types.update_enterprise_profile_input)
    (sel : ('a, Types.update_enterprise_profile_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseProfile" "UpdateEnterpriseProfilePayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdateEnterpriseProfileInput!" Input.jsont input ]
    sel

(** Sets whether repository projects are enabled for a enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseRepositoryProjectsSetting}} *)
let update_enterprise_repository_projects_setting
    ~(input : Types.update_enterprise_repository_projects_setting_input)
    (sel :
      ( 'a,
        Types.update_enterprise_repository_projects_setting_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseRepositoryProjectsSetting"
    "UpdateEnterpriseRepositoryProjectsSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateEnterpriseRepositoryProjectsSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets the two-factor authentication methods that users of an enterprise may not use.

{ul
 {- [input]: Parameters for UpdateEnterpriseTwoFactorAuthenticationDisallowedMethodsSetting}} *)
let update_enterprise_two_factor_authentication_disallowed_methods_setting
    ~(input :
       Types
       .update_enterprise_two_factor_authentication_disallowed_methods_setting_input)
    (sel :
      ( 'a,
        Types
        .update_enterprise_two_factor_authentication_disallowed_methods_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseTwoFactorAuthenticationDisallowedMethodsSetting"
    "UpdateEnterpriseTwoFactorAuthenticationDisallowedMethodsSettingPayload"
    Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseTwoFactorAuthenticationDisallowedMethodsSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets whether two factor authentication is required for all users in an enterprise.

{ul
 {- [input]: Parameters for UpdateEnterpriseTwoFactorAuthenticationRequiredSetting}} *)
let update_enterprise_two_factor_authentication_required_setting
    ~(input :
       Types.update_enterprise_two_factor_authentication_required_setting_input)
    (sel :
      ( 'a,
        Types
        .update_enterprise_two_factor_authentication_required_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnterpriseTwoFactorAuthenticationRequiredSetting"
    "UpdateEnterpriseTwoFactorAuthenticationRequiredSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateEnterpriseTwoFactorAuthenticationRequiredSettingInput!"
          Input.jsont input;
      ]
    sel

(** Updates an environment.

{ul
 {- [input]: Parameters for UpdateEnvironment}} *)
let update_environment ~(input : Types.update_environment_input)
    (sel : ('a, Types.update_environment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateEnvironment" "UpdateEnvironmentPayload" Field.named
    ~args:[ Field.arg "input" "UpdateEnvironmentInput!" Input.jsont input ]
    sel

(** Sets whether an IP allow list is enabled on an owner.

{ul
 {- [input]: Parameters for UpdateIpAllowListEnabledSetting}} *)
let update_ip_allow_list_enabled_setting
    ~(input : Types.update_ip_allow_list_enabled_setting_input)
    (sel : ('a, Types.update_ip_allow_list_enabled_setting_payload) Selection.t)
    : ('a option, Types.mutation) Selection.t =
  Field.obj "updateIpAllowListEnabledSetting"
    "UpdateIpAllowListEnabledSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateIpAllowListEnabledSettingInput!" Input.jsont
          input;
      ]
    sel

(** Updates an IP allow list entry.

{ul
 {- [input]: Parameters for UpdateIpAllowListEntry}} *)
let update_ip_allow_list_entry ~(input : Types.update_ip_allow_list_entry_input)
    (sel : ('a, Types.update_ip_allow_list_entry_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateIpAllowListEntry" "UpdateIpAllowListEntryPayload" Field.named
    ~args:[ Field.arg "input" "UpdateIpAllowListEntryInput!" Input.jsont input ]
    sel

(** Sets whether IP allow list configuration for installed GitHub Apps is enabled on an owner.

{ul
 {- [input]: Parameters for UpdateIpAllowListForInstalledAppsEnabledSetting}} *)
let update_ip_allow_list_for_installed_apps_enabled_setting
    ~(input :
       Types.update_ip_allow_list_for_installed_apps_enabled_setting_input)
    (sel :
      ( 'a,
        Types.update_ip_allow_list_for_installed_apps_enabled_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateIpAllowListForInstalledAppsEnabledSetting"
    "UpdateIpAllowListForInstalledAppsEnabledSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateIpAllowListForInstalledAppsEnabledSettingInput!" Input.jsont
          input;
      ]
    sel

(** Sets whether IP allow list user-level enforcement is enabled on an enterprise.

{ul
 {- [input]: Parameters for UpdateIpAllowListUserLevelEnforcementEnabledSetting}} *)
let update_ip_allow_list_user_level_enforcement_enabled_setting
    ~(input :
       Types.update_ip_allow_list_user_level_enforcement_enabled_setting_input)
    (sel :
      ( 'a,
        Types
        .update_ip_allow_list_user_level_enforcement_enabled_setting_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateIpAllowListUserLevelEnforcementEnabledSetting"
    "UpdateIpAllowListUserLevelEnforcementEnabledSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateIpAllowListUserLevelEnforcementEnabledSettingInput!"
          Input.jsont input;
      ]
    sel

(** Updates an Issue.

{ul
 {- [input]: Parameters for UpdateIssue}} *)
let update_issue ~(input : Types.update_issue_input)
    (sel : ('a, Types.update_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateIssue" "UpdateIssuePayload" Field.named
    ~args:[ Field.arg "input" "UpdateIssueInput!" Input.jsont input ]
    sel

(** Updates an IssueComment object.

{ul
 {- [input]: Parameters for UpdateIssueComment}} *)
let update_issue_comment ~(input : Types.update_issue_comment_input)
    (sel : ('a, Types.update_issue_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateIssueComment" "UpdateIssueCommentPayload" Field.named
    ~args:[ Field.arg "input" "UpdateIssueCommentInput!" Input.jsont input ]
    sel

(** Updates an issue field.

{ul
 {- [input]: Parameters for UpdateIssueField}} *)
let update_issue_field ~(input : Types.update_issue_field_input)
    (sel : ('a, Types.update_issue_field_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateIssueField" "UpdateIssueFieldPayload" Field.named
    ~args:[ Field.arg "input" "UpdateIssueFieldInput!" Input.jsont input ]
    sel

(** Updates an existing issue field value for an issue.

{ul
 {- [input]: Parameters for UpdateIssueFieldValue}} *)
let update_issue_field_value ~(input : Types.update_issue_field_value_input)
    (sel : ('a, Types.update_issue_field_value_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateIssueFieldValue" "UpdateIssueFieldValuePayload" Field.named
    ~args:[ Field.arg "input" "UpdateIssueFieldValueInput!" Input.jsont input ]
    sel

(** Updates the issue type on an issue

{ul
 {- [input]: Parameters for UpdateIssueIssueType}} *)
let update_issue_issue_type ~(input : Types.update_issue_issue_type_input)
    (sel : ('a, Types.update_issue_issue_type_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateIssueIssueType" "UpdateIssueIssueTypePayload" Field.named
    ~args:[ Field.arg "input" "UpdateIssueIssueTypeInput!" Input.jsont input ]
    sel

(** Update an issue type

{ul
 {- [input]: Parameters for UpdateIssueType}} *)
let update_issue_type ~(input : Types.update_issue_type_input)
    (sel : ('a, Types.update_issue_type_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateIssueType" "UpdateIssueTypePayload" Field.named
    ~args:[ Field.arg "input" "UpdateIssueTypeInput!" Input.jsont input ]
    sel

(** Updates an existing label.

{ul
 {- [input]: Parameters for UpdateLabel}} *)
let update_label ~(input : Types.update_label_input)
    (sel : ('a, Types.update_label_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateLabel" "UpdateLabelPayload" Field.named
    ~args:[ Field.arg "input" "UpdateLabelInput!" Input.jsont input ]
    sel

(** Update the setting to restrict notifications to only verified or approved domains available to an owner.

{ul
 {- [input]: Parameters for UpdateNotificationRestrictionSetting}} *)
let update_notification_restriction_setting
    ~(input : Types.update_notification_restriction_setting_input)
    (sel :
      ('a, Types.update_notification_restriction_setting_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateNotificationRestrictionSetting"
    "UpdateNotificationRestrictionSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateNotificationRestrictionSettingInput!"
          Input.jsont input;
      ]
    sel

(** Sets whether private repository forks are enabled for an organization.

{ul
 {- [input]: Parameters for UpdateOrganizationAllowPrivateRepositoryForkingSetting}} *)
let update_organization_allow_private_repository_forking_setting
    ~(input :
       Types.update_organization_allow_private_repository_forking_setting_input)
    (sel :
      ( 'a,
        Types
        .update_organization_allow_private_repository_forking_setting_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateOrganizationAllowPrivateRepositoryForkingSetting"
    "UpdateOrganizationAllowPrivateRepositoryForkingSettingPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateOrganizationAllowPrivateRepositoryForkingSettingInput!"
          Input.jsont input;
      ]
    sel

(** Updates an organization's Copilot code review policy when the enterprise delegates control to organization administrators.

{ul
 {- [input]: Parameters for UpdateOrganizationCopilotCodeReviewPolicy}} *)
let update_organization_copilot_code_review_policy
    ~(input : Types.update_organization_copilot_code_review_policy_input)
    (sel :
      ( 'a,
        Types.update_organization_copilot_code_review_policy_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateOrganizationCopilotCodeReviewPolicy"
    "UpdateOrganizationCopilotCodeReviewPolicyPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateOrganizationCopilotCodeReviewPolicyInput!"
          Input.jsont input;
      ]
    sel

(** Sets the runner configuration that Copilot code review uses for an organization. A LABELED runner requires at least one label or a runner group. Invalid input does not change the configuration.

{ul
 {- [input]: Parameters for UpdateOrganizationCopilotCodeReviewRunnerConfiguration}} *)
let update_organization_copilot_code_review_runner_configuration
    ~(input :
       Types.update_organization_copilot_code_review_runner_configuration_input)
    (sel :
      ( 'a,
        Types
        .update_organization_copilot_code_review_runner_configuration_payload
      )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateOrganizationCopilotCodeReviewRunnerConfiguration"
    "UpdateOrganizationCopilotCodeReviewRunnerConfigurationPayload" Field.named
    ~args:
      [
        Field.arg "input"
          "UpdateOrganizationCopilotCodeReviewRunnerConfigurationInput!"
          Input.jsont input;
      ]
    sel

(** Updates an organization's Copilot code review settings. Omitted settings are not changed.

{ul
 {- [input]: Parameters for UpdateOrganizationCopilotCodeReviewSettings}} *)
let update_organization_copilot_code_review_settings
    ~(input : Types.update_organization_copilot_code_review_settings_input)
    (sel :
      ( 'a,
        Types.update_organization_copilot_code_review_settings_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateOrganizationCopilotCodeReviewSettings"
    "UpdateOrganizationCopilotCodeReviewSettingsPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateOrganizationCopilotCodeReviewSettingsInput!"
          Input.jsont input;
      ]
    sel

(** Sets whether contributors are required to sign off on web-based commits for repositories in an organization.

{ul
 {- [input]: Parameters for UpdateOrganizationWebCommitSignoffSetting}} *)
let update_organization_web_commit_signoff_setting
    ~(input : Types.update_organization_web_commit_signoff_setting_input)
    (sel :
      ( 'a,
        Types.update_organization_web_commit_signoff_setting_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateOrganizationWebCommitSignoffSetting"
    "UpdateOrganizationWebCommitSignoffSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateOrganizationWebCommitSignoffSettingInput!"
          Input.jsont input;
      ]
    sel

(** Toggle the setting for your GitHub Sponsors profile that allows other GitHub accounts to sponsor you on GitHub while paying for the sponsorship on Patreon. Only applicable when you have a GitHub Sponsors profile and have connected your GitHub account with Patreon.

{ul
 {- [input]: Parameters for UpdatePatreonSponsorability}} *)
let update_patreon_sponsorability
    ~(input : Types.update_patreon_sponsorability_input)
    (sel : ('a, Types.update_patreon_sponsorability_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updatePatreonSponsorability" "UpdatePatreonSponsorabilityPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "UpdatePatreonSponsorabilityInput!" Input.jsont input;
      ]
    sel

include (
  struct
    let update_project ~(input : Types.update_project_input)
        (sel : ('a, Types.update_project_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "updateProject" "UpdateProjectPayload" Field.named
        ~args:[ Field.arg "input" "UpdateProjectInput!" Input.jsont input ]
        sel
  end :
    sig
      val update_project :
        input:Types.update_project_input ->
        ('a, Types.update_project_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Updates an existing project.

{ul
 {- [input]: Parameters for UpdateProject}} *)
    end)

include (
  struct
    let update_project_card ~(input : Types.update_project_card_input)
        (sel : ('a, Types.update_project_card_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "updateProjectCard" "UpdateProjectCardPayload" Field.named
        ~args:[ Field.arg "input" "UpdateProjectCardInput!" Input.jsont input ]
        sel
  end :
    sig
      val update_project_card :
        input:Types.update_project_card_input ->
        ('a, Types.update_project_card_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Updates an existing project card.

{ul
 {- [input]: Parameters for UpdateProjectCard}} *)
    end)

include (
  struct
    let update_project_column ~(input : Types.update_project_column_input)
        (sel : ('a, Types.update_project_column_payload) Selection.t) :
        ('a option, Types.mutation) Selection.t =
      Field.obj "updateProjectColumn" "UpdateProjectColumnPayload" Field.named
        ~args:
          [ Field.arg "input" "UpdateProjectColumnInput!" Input.jsont input ]
        sel
  end :
    sig
      val update_project_column :
        input:Types.update_project_column_input ->
        ('a, Types.update_project_column_payload) Selection.t ->
        ('a option, Types.mutation) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Updates an existing project column.

{ul
 {- [input]: Parameters for UpdateProjectColumn}} *)
    end)

(** Updates an existing project.

{ul
 {- [input]: Parameters for UpdateProjectV2}} *)
let update_project_v2 ~(input : Types.update_project_v2_input)
    (sel : ('a, Types.update_project_v2_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2" "UpdateProjectV2Payload" Field.named
    ~args:[ Field.arg "input" "UpdateProjectV2Input!" Input.jsont input ]
    sel

(** Update the collaborators on a team or a project

{ul
 {- [input]: Parameters for UpdateProjectV2Collaborators}} *)
let update_project_v2_collaborators
    ~(input : Types.update_project_v2_collaborators_input)
    (sel : ('a, Types.update_project_v2_collaborators_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2Collaborators" "UpdateProjectV2CollaboratorsPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "UpdateProjectV2CollaboratorsInput!" Input.jsont input;
      ]
    sel

(** Updates a draft issue within a Project.

{ul
 {- [input]: Parameters for UpdateProjectV2DraftIssue}} *)
let update_project_v2_draft_issue
    ~(input : Types.update_project_v2_draft_issue_input)
    (sel : ('a, Types.update_project_v2_draft_issue_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2DraftIssue" "UpdateProjectV2DraftIssuePayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdateProjectV2DraftIssueInput!" Input.jsont input ]
    sel

(** Update a project field.

{ul
 {- [input]: Parameters for UpdateProjectV2Field}} *)
let update_project_v2_field ~(input : Types.update_project_v2_field_input)
    (sel : ('a, Types.update_project_v2_field_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2Field" "UpdateProjectV2FieldPayload" Field.named
    ~args:[ Field.arg "input" "UpdateProjectV2FieldInput!" Input.jsont input ]
    sel

(** This mutation updates the value of a field for an item in a Project. Currently only single-select, multi-select, text, number, date, and iteration fields are supported.

{ul
 {- [input]: Parameters for UpdateProjectV2ItemFieldValue}} *)
let update_project_v2_item_field_value
    ~(input : Types.update_project_v2_item_field_value_input)
    (sel : ('a, Types.update_project_v2_item_field_value_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2ItemFieldValue"
    "UpdateProjectV2ItemFieldValuePayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateProjectV2ItemFieldValueInput!" Input.jsont
          input;
      ]
    sel

(** This mutation updates the position of the item in the project, where the position represents the priority of an item.

{ul
 {- [input]: Parameters for UpdateProjectV2ItemPosition}} *)
let update_project_v2_item_position
    ~(input : Types.update_project_v2_item_position_input)
    (sel : ('a, Types.update_project_v2_item_position_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2ItemPosition" "UpdateProjectV2ItemPositionPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "UpdateProjectV2ItemPositionInput!" Input.jsont input;
      ]
    sel

(** Updates a status update within a Project.

{ul
 {- [input]: Parameters for UpdateProjectV2StatusUpdate}} *)
let update_project_v2_status_update
    ~(input : Types.update_project_v2_status_update_input)
    (sel : ('a, Types.update_project_v2_status_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2StatusUpdate" "UpdateProjectV2StatusUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "input" "UpdateProjectV2StatusUpdateInput!" Input.jsont input;
      ]
    sel

(** Updates an existing view in a project.

{ul
 {- [input]: Parameters for UpdateProjectV2View}} *)
let update_project_v2_view ~(input : Types.update_project_v2_view_input)
    (sel : ('a, Types.update_project_v2_view_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateProjectV2View" "UpdateProjectV2ViewPayload" Field.named
    ~args:[ Field.arg "input" "UpdateProjectV2ViewInput!" Input.jsont input ]
    sel

(** Update a pull request

{ul
 {- [input]: Parameters for UpdatePullRequest}} *)
let update_pull_request ~(input : Types.update_pull_request_input)
    (sel : ('a, Types.update_pull_request_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updatePullRequest" "UpdatePullRequestPayload" Field.named
    ~args:[ Field.arg "input" "UpdatePullRequestInput!" Input.jsont input ]
    sel

(** Merge or Rebase HEAD from upstream branch into pull request branch

{ul
 {- [input]: Parameters for UpdatePullRequestBranch}} *)
let update_pull_request_branch ~(input : Types.update_pull_request_branch_input)
    (sel : ('a, Types.update_pull_request_branch_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updatePullRequestBranch" "UpdatePullRequestBranchPayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdatePullRequestBranchInput!" Input.jsont input ]
    sel

(** Updates the body of a pull request review.

{ul
 {- [input]: Parameters for UpdatePullRequestReview}} *)
let update_pull_request_review ~(input : Types.update_pull_request_review_input)
    (sel : ('a, Types.update_pull_request_review_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updatePullRequestReview" "UpdatePullRequestReviewPayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdatePullRequestReviewInput!" Input.jsont input ]
    sel

(** Updates a pull request review comment.

{ul
 {- [input]: Parameters for UpdatePullRequestReviewComment}} *)
let update_pull_request_review_comment
    ~(input : Types.update_pull_request_review_comment_input)
    (sel : ('a, Types.update_pull_request_review_comment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updatePullRequestReviewComment"
    "UpdatePullRequestReviewCommentPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdatePullRequestReviewCommentInput!" Input.jsont
          input;
      ]
    sel

(** Update a Git Ref.

{ul
 {- [input]: Parameters for UpdateRef}} *)
let update_ref ~(input : Types.update_ref_input)
    (sel : ('a, Types.update_ref_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateRef" "UpdateRefPayload" Field.named
    ~args:[ Field.arg "input" "UpdateRefInput!" Input.jsont input ]
    sel

(** Creates, updates and/or deletes multiple refs in a repository.

This mutation takes a list of [RefUpdate]s and performs these updates on the repository. All updates are performed atomically, meaning that if one of them is rejected, no other ref will be modified.

[RefUpdate.beforeOid] specifies that the given reference needs to point to the given value before performing any updates. A value of [0000000000000000000000000000000000000000] can be used to verify that the references should not exist.

[RefUpdate.afterOid] specifies the value that the given reference will point to after performing all updates. A value of [0000000000000000000000000000000000000000] can be used to delete a reference.

If [RefUpdate.force] is set to [true], a non-fast-forward updates for the given reference will be allowed.

{ul
 {- [input]: Parameters for UpdateRefs}} *)
let update_refs ~(input : Types.update_refs_input)
    (sel : ('a, Types.update_refs_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateRefs" "UpdateRefsPayload" Field.named
    ~args:[ Field.arg "input" "UpdateRefsInput!" Input.jsont input ]
    sel

(** Update information about a repository.

{ul
 {- [input]: Parameters for UpdateRepository}} *)
let update_repository ~(input : Types.update_repository_input)
    (sel : ('a, Types.update_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateRepository" "UpdateRepositoryPayload" Field.named
    ~args:[ Field.arg "input" "UpdateRepositoryInput!" Input.jsont input ]
    sel

(** Updates a repository's Copilot code review settings. Omitted settings are not changed.

{ul
 {- [input]: Parameters for UpdateRepositoryCopilotCodeReviewSettings}} *)
let update_repository_copilot_code_review_settings
    ~(input : Types.update_repository_copilot_code_review_settings_input)
    (sel :
      ( 'a,
        Types.update_repository_copilot_code_review_settings_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateRepositoryCopilotCodeReviewSettings"
    "UpdateRepositoryCopilotCodeReviewSettingsPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateRepositoryCopilotCodeReviewSettingsInput!"
          Input.jsont input;
      ]
    sel

(** Update a repository custom property.

{ul
 {- [input]: Parameters for UpdateRepositoryCustomProperty}} *)
let update_repository_custom_property
    ~(input : Types.update_repository_custom_property_input)
    (sel : ('a, Types.update_repository_custom_property_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateRepositoryCustomProperty"
    "UpdateRepositoryCustomPropertyPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateRepositoryCustomPropertyInput!" Input.jsont
          input;
      ]
    sel

(** Update a repository ruleset

{ul
 {- [input]: Parameters for UpdateRepositoryRuleset}} *)
let update_repository_ruleset ~(input : Types.update_repository_ruleset_input)
    (sel : ('a, Types.update_repository_ruleset_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateRepositoryRuleset" "UpdateRepositoryRulesetPayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdateRepositoryRulesetInput!" Input.jsont input ]
    sel

(** Sets whether contributors are required to sign off on web-based commits for a repository.

{ul
 {- [input]: Parameters for UpdateRepositoryWebCommitSignoffSetting}} *)
let update_repository_web_commit_signoff_setting
    ~(input : Types.update_repository_web_commit_signoff_setting_input)
    (sel :
      ( 'a,
        Types.update_repository_web_commit_signoff_setting_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "updateRepositoryWebCommitSignoffSetting"
    "UpdateRepositoryWebCommitSignoffSettingPayload" Field.named
    ~args:
      [
        Field.arg "input" "UpdateRepositoryWebCommitSignoffSettingInput!"
          Input.jsont input;
      ]
    sel

(** Change visibility of your sponsorship and opt in or out of email updates from the maintainer.

{ul
 {- [input]: Parameters for UpdateSponsorshipPreferences}} *)
let update_sponsorship_preferences
    ~(input : Types.update_sponsorship_preferences_input)
    (sel : ('a, Types.update_sponsorship_preferences_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateSponsorshipPreferences" "UpdateSponsorshipPreferencesPayload"
    Field.named
    ~args:
      [
        Field.arg "input" "UpdateSponsorshipPreferencesInput!" Input.jsont input;
      ]
    sel

(** Updates the state for subscribable subjects.

{ul
 {- [input]: Parameters for UpdateSubscription}} *)
let update_subscription ~(input : Types.update_subscription_input)
    (sel : ('a, Types.update_subscription_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateSubscription" "UpdateSubscriptionPayload" Field.named
    ~args:[ Field.arg "input" "UpdateSubscriptionInput!" Input.jsont input ]
    sel

(** Updates team review assignment.

{ul
 {- [input]: Parameters for UpdateTeamReviewAssignment}} *)
let update_team_review_assignment
    ~(input : Types.update_team_review_assignment_input)
    (sel : ('a, Types.update_team_review_assignment_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateTeamReviewAssignment" "UpdateTeamReviewAssignmentPayload"
    Field.named
    ~args:
      [ Field.arg "input" "UpdateTeamReviewAssignmentInput!" Input.jsont input ]
    sel

(** Update team repository.

{ul
 {- [input]: Parameters for UpdateTeamsRepository}} *)
let update_teams_repository ~(input : Types.update_teams_repository_input)
    (sel : ('a, Types.update_teams_repository_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateTeamsRepository" "UpdateTeamsRepositoryPayload" Field.named
    ~args:[ Field.arg "input" "UpdateTeamsRepositoryInput!" Input.jsont input ]
    sel

(** Replaces the repository's topics with the given topics.

{ul
 {- [input]: Parameters for UpdateTopics}} *)
let update_topics ~(input : Types.update_topics_input)
    (sel : ('a, Types.update_topics_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateTopics" "UpdateTopicsPayload" Field.named
    ~args:[ Field.arg "input" "UpdateTopicsInput!" Input.jsont input ]
    sel

(** Updates an existing user list.

{ul
 {- [input]: Parameters for UpdateUserList}} *)
let update_user_list ~(input : Types.update_user_list_input)
    (sel : ('a, Types.update_user_list_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateUserList" "UpdateUserListPayload" Field.named
    ~args:[ Field.arg "input" "UpdateUserListInput!" Input.jsont input ]
    sel

(** Updates which of the viewer's lists an item belongs to

{ul
 {- [input]: Parameters for UpdateUserListsForItem}} *)
let update_user_lists_for_item ~(input : Types.update_user_lists_for_item_input)
    (sel : ('a, Types.update_user_lists_for_item_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "updateUserListsForItem" "UpdateUserListsForItemPayload" Field.named
    ~args:[ Field.arg "input" "UpdateUserListsForItemInput!" Input.jsont input ]
    sel

(** Verify that a verifiable domain has the expected DNS record.

{ul
 {- [input]: Parameters for VerifyVerifiableDomain}} *)
let verify_verifiable_domain ~(input : Types.verify_verifiable_domain_input)
    (sel : ('a, Types.verify_verifiable_domain_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "verifyVerifiableDomain" "VerifyVerifiableDomainPayload" Field.named
    ~args:[ Field.arg "input" "VerifyVerifiableDomainInput!" Input.jsont input ]
    sel
