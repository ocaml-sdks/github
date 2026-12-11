(** The object type [SubIssueAddedEvent].

Represents a 'sub_issue_added' event on a given issue. *)

open Graphql_select

type t = Types.sub_issue_added_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the SubIssueAddedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The sub-issue added. *)
let sub_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "subIssue" "Issue" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [SubIssueAddedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"SubIssueAddedEvent" sel ids
