(** The object type [ReviewDismissedEvent].

Represents a 'review_dismissed' event on a given issue or pull request. *)

open Graphql_select

type t = Types.review_dismissed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** Identifies the optional message associated with the 'review_dismissed' event. *)
let dismissal_message : (string option, t) Selection.t =
  Field.scalar "dismissalMessage" "String" Field.named Jsont.string

(** Identifies the optional message associated with the event, rendered to HTML. *)
let dismissal_message_html : (string option, t) Selection.t =
  Field.scalar "dismissalMessageHTML" "String" Field.named Jsont.string

(** The Node ID of the ReviewDismissedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the previous state of the review with the 'review_dismissed' event. *)
let previous_review_state : (Types.pull_request_review_state, t) Selection.t =
  Field.scalar "previousReviewState" "PullRequestReviewState"
    Field.(non_null named)
    Pull_request_review_state.jsont

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** Identifies the commit which caused the review to become stale. *)
let pull_request_commit (sel : ('a, Types.pull_request_commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequestCommit" "PullRequestCommit" Field.named sel

(** The HTTP path for this review dismissed event. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the review associated with the 'review_dismissed' event. *)
let review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "review" "PullRequestReview" Field.named sel

(** The HTTP URL for this review dismissed event. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [ReviewDismissedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ReviewDismissedEvent" sel ids
