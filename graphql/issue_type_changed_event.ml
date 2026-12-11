(** The object type [IssueTypeChangedEvent].

Represents a 'issue_type_changed' event on a given issue. *)

open Graphql_select

type t = Types.issue_type_changed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the IssueTypeChangedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The intent behind the agent's action, including rationale and confidence. *)
let intent (sel : ('a, Types.issue_update_intent) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "intent" "IssueUpdateIntent" Field.named sel

(** The issue type added. *)
let issue_type (sel : ('a, Types.issue_type) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueType" "IssueType" Field.named sel

(** The issue type removed. *)
let prev_issue_type (sel : ('a, Types.issue_type) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "prevIssueType" "IssueType" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [IssueTypeChangedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueTypeChangedEvent" sel ids
