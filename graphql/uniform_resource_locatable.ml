(** The interface [UniformResourceLocatable].

Represents a type that can be retrieved by a URL. *)

open Graphql_select

type t = Types.uniform_resource_locatable

(** The HTML path to this resource. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The URL to this resource. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [on_bot sel] is [sel] on the objects of type [Bot], and [None] on the others. *)
let on_bot (sel : ('a, Types.bot) Selection.t) : ('a option, t) Selection.t =
  Field.on "Bot" [ "Bot" ] sel

(** [on_check_run sel] is [sel] on the objects of type [CheckRun], and [None] on the others. *)
let on_check_run (sel : ('a, Types.check_run) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CheckRun" [ "CheckRun" ] sel

(** [on_closed_event sel] is [sel] on the objects of type [ClosedEvent], and [None] on the others. *)
let on_closed_event (sel : ('a, Types.closed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ClosedEvent" [ "ClosedEvent" ] sel

(** [on_commit sel] is [sel] on the objects of type [Commit], and [None] on the others. *)
let on_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Commit" [ "Commit" ] sel

(** [on_convert_to_draft_event sel] is [sel] on the objects of type [ConvertToDraftEvent], and [None] on the others. *)
let on_convert_to_draft_event
    (sel : ('a, Types.convert_to_draft_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertToDraftEvent" [ "ConvertToDraftEvent" ] sel

(** [on_cross_referenced_event sel] is [sel] on the objects of type [CrossReferencedEvent], and [None] on the others. *)
let on_cross_referenced_event
    (sel : ('a, Types.cross_referenced_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CrossReferencedEvent" [ "CrossReferencedEvent" ] sel

(** [on_gist sel] is [sel] on the objects of type [Gist], and [None] on the others. *)
let on_gist (sel : ('a, Types.gist) Selection.t) : ('a option, t) Selection.t =
  Field.on "Gist" [ "Gist" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_mannequin sel] is [sel] on the objects of type [Mannequin], and [None] on the others. *)
let on_mannequin (sel : ('a, Types.mannequin) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Mannequin" [ "Mannequin" ] sel

(** [on_merged_event sel] is [sel] on the objects of type [MergedEvent], and [None] on the others. *)
let on_merged_event (sel : ('a, Types.merged_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MergedEvent" [ "MergedEvent" ] sel

(** [on_milestone sel] is [sel] on the objects of type [Milestone], and [None] on the others. *)
let on_milestone (sel : ('a, Types.milestone) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Milestone" [ "Milestone" ] sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

(** [on_pull_request_commit sel] is [sel] on the objects of type [PullRequestCommit], and [None] on the others. *)
let on_pull_request_commit (sel : ('a, Types.pull_request_commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestCommit" [ "PullRequestCommit" ] sel

(** [on_ready_for_review_event sel] is [sel] on the objects of type [ReadyForReviewEvent], and [None] on the others. *)
let on_ready_for_review_event
    (sel : ('a, Types.ready_for_review_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReadyForReviewEvent" [ "ReadyForReviewEvent" ] sel

(** [on_release sel] is [sel] on the objects of type [Release], and [None] on the others. *)
let on_release (sel : ('a, Types.release) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Release" [ "Release" ] sel

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

(** [on_repository_topic sel] is [sel] on the objects of type [RepositoryTopic], and [None] on the others. *)
let on_repository_topic (sel : ('a, Types.repository_topic) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryTopic" [ "RepositoryTopic" ] sel

(** [on_review_dismissed_event sel] is [sel] on the objects of type [ReviewDismissedEvent], and [None] on the others. *)
let on_review_dismissed_event
    (sel : ('a, Types.review_dismissed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewDismissedEvent" [ "ReviewDismissedEvent" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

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
  Field.on "Actor" [ "Bot"; "Mannequin"; "Organization"; "User" ] sel

(** [on_agentic sel] is [sel] on the objects that implement [Agentic], and [None] on the others. *)
let on_agentic (sel : ('a, Types.agentic) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Agentic" [ "User" ] sel

(** [on_assignable sel] is [sel] on the objects that implement [Assignable], and [None] on the others. *)
let on_assignable (sel : ('a, Types.assignable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Assignable" [ "Issue"; "PullRequest" ] sel

(** [on_closable sel] is [sel] on the objects that implement [Closable], and [None] on the others. *)
let on_closable (sel : ('a, Types.closable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Closable" [ "Issue"; "Milestone"; "PullRequest" ] sel

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment" [ "Issue"; "PullRequest" ] sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable" [ "Issue" ] sel

(** [on_git_object sel] is [sel] on the objects that implement [GitObject], and [None] on the others. *)
let on_git_object (sel : ('a, Types.git_object) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GitObject" [ "Commit" ] sel

(** [on_labelable sel] is [sel] on the objects that implement [Labelable], and [None] on the others. *)
let on_labelable (sel : ('a, Types.labelable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Labelable" [ "Issue"; "PullRequest" ] sel

(** [on_lockable sel] is [sel] on the objects that implement [Lockable], and [None] on the others. *)
let on_lockable (sel : ('a, Types.lockable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Lockable" [ "Issue"; "PullRequest" ] sel

(** [on_member_statusable sel] is [sel] on the objects that implement [MemberStatusable], and [None] on the others. *)
let on_member_statusable (sel : ('a, Types.member_statusable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberStatusable" [ "Organization" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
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

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "Organization"; "Repository"; "User" ] sel

(** [on_profile_owner sel] is [sel] on the objects that implement [ProfileOwner], and [None] on the others. *)
let on_profile_owner (sel : ('a, Types.profile_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProfileOwner" [ "Organization"; "User" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "Organization"; "Repository"; "User" ] sel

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
  Field.on "Reactable" [ "Issue"; "PullRequest"; "Release" ] sel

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
  Field.on "RepositoryNode" [ "Issue"; "PullRequest" ] sel

(** [on_repository_owner sel] is [sel] on the objects that implement [RepositoryOwner], and [None] on the others. *)
let on_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryOwner" [ "Organization"; "User" ] sel

(** [on_requirable_by_pull_request sel] is [sel] on the objects that implement [RequirableByPullRequest], and [None] on the others. *)
let on_requirable_by_pull_request
    (sel : ('a, Types.requirable_by_pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RequirableByPullRequest" [ "CheckRun" ] sel

(** [on_sponsorable sel] is [sel] on the objects that implement [Sponsorable], and [None] on the others. *)
let on_sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Sponsorable" [ "Organization"; "User" ] sel

(** [on_starrable sel] is [sel] on the objects that implement [Starrable], and [None] on the others. *)
let on_starrable (sel : ('a, Types.starrable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Starrable" [ "Gist"; "Repository" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Commit"; "Issue"; "PullRequest"; "Repository" ] sel

(** [on_subscribable_thread sel] is [sel] on the objects that implement [SubscribableThread], and [None] on the others. *)
let on_subscribable_thread (sel : ('a, Types.subscribable_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribableThread" [ "Issue" ] sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable" [ "Issue"; "PullRequest" ] sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment" [ "Issue"; "PullRequest" ] sel
