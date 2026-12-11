(** The object type [UnmarkedAsDuplicateEvent].

Represents an 'unmarked_as_duplicate' event on a given issue or pull request. *)

open Graphql_select

type t = Types.unmarked_as_duplicate_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** The authoritative issue or pull request which has been duplicated by another. *)
let canonical (sel : ('a, Types.issue_or_pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "canonical" "IssueOrPullRequest" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The issue or pull request which has been marked as a duplicate of another. *)
let duplicate (sel : ('a, Types.issue_or_pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "duplicate" "IssueOrPullRequest" Field.named sel

(** The Node ID of the UnmarkedAsDuplicateEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Canonical and duplicate belong to different repositories. *)
let is_cross_repository : (bool, t) Selection.t =
  Field.scalar "isCrossRepository" "Boolean" Field.(non_null named) Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [UnmarkedAsDuplicateEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"UnmarkedAsDuplicateEvent" sel ids
