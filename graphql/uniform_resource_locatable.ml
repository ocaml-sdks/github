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
