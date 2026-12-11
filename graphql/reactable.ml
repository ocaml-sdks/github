(** The interface [Reactable].

Represents a subject that can be reacted on. *)

open Graphql_select

type t = Types.reactable

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the Reactable object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of reactions grouped by content left on the subject. *)
let reaction_groups (sel : ('a, Types.reaction_group) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "reactionGroups" "ReactionGroup" Field.(list (non_null named)) sel

(** A list of Reactions left on the Issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions ?after ?before ?first ?last ?content ?order_by
    (sel : ('a, Types.reaction_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "reactions" "ReactionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "content" "ReactionContent" Reaction_content.jsont content;
        Field.opt "orderBy" "ReactionOrder" Input.jsont
          (order_by : Types.reaction_order option);
      ]
    sel

(** Can user react to this subject *)
let viewer_can_react : (bool, t) Selection.t =
  Field.scalar "viewerCanReact" "Boolean" Field.(non_null named) Jsont.bool

(** [on_commit_comment sel] is [sel] on the objects of type [CommitComment], and [None] on the others. *)
let on_commit_comment (sel : ('a, Types.commit_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CommitComment" [ "CommitComment" ] sel

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_discussion_comment sel] is [sel] on the objects of type [DiscussionComment], and [None] on the others. *)
let on_discussion_comment (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionComment" [ "DiscussionComment" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_issue_comment sel] is [sel] on the objects of type [IssueComment], and [None] on the others. *)
let on_issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueComment" [ "IssueComment" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

(** [on_pull_request_review sel] is [sel] on the objects of type [PullRequestReview], and [None] on the others. *)
let on_pull_request_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReview" [ "PullRequestReview" ] sel

(** [on_pull_request_review_comment sel] is [sel] on the objects of type [PullRequestReviewComment], and [None] on the others. *)
let on_pull_request_review_comment
    (sel : ('a, Types.pull_request_review_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequestReviewComment" [ "PullRequestReviewComment" ] sel

(** [on_release sel] is [sel] on the objects of type [Release], and [None] on the others. *)
let on_release (sel : ('a, Types.release) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Release" [ "Release" ] sel

(** [on_assignable sel] is [sel] on the objects that implement [Assignable], and [None] on the others. *)
let on_assignable (sel : ('a, Types.assignable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Assignable" [ "Issue"; "PullRequest" ] sel

(** [on_closable sel] is [sel] on the objects that implement [Closable], and [None] on the others. *)
let on_closable (sel : ('a, Types.closable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Closable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment"
    [
      "CommitComment";
      "Discussion";
      "DiscussionComment";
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
      "Issue";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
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

(** [on_minimizable sel] is [sel] on the objects that implement [Minimizable], and [None] on the others. *)
let on_minimizable (sel : ('a, Types.minimizable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Minimizable"
    [
      "CommitComment";
      "DiscussionComment";
      "IssueComment";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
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

(** [on_pinnable sel] is [sel] on the objects that implement [Pinnable], and [None] on the others. *)
let on_pinnable (sel : ('a, Types.pinnable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Pinnable" [ "IssueComment" ] sel

(** [on_project_v2_owner sel] is [sel] on the objects that implement [ProjectV2Owner], and [None] on the others. *)
let on_project_v2_owner (sel : ('a, Types.project_v2_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Owner" [ "Issue"; "PullRequest" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode"
    [
      "CommitComment";
      "Discussion";
      "Issue";
      "IssueComment";
      "PullRequest";
      "PullRequestReview";
      "PullRequestReviewComment";
    ]
    sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_subscribable_thread sel] is [sel] on the objects that implement [SubscribableThread], and [None] on the others. *)
let on_subscribable_thread (sel : ('a, Types.subscribable_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribableThread" [ "Issue" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable" [ "Issue"; "PullRequest"; "Release" ] sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable"
    [
      "CommitComment";
      "Discussion";
      "DiscussionComment";
      "Issue";
      "IssueComment";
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
