(** The object type [ClosedEvent].

Represents a 'closed' event on any [Closable]. *)

open Graphql_select

type t = Types.closed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Object that was closed. *)
let closable (sel : ('a, Types.closable) Selection.t) : ('a, t) Selection.t =
  Field.obj "closable" "Closable" Field.(non_null named) sel

(** Object which triggered the creation of this event. *)
let closer (sel : ('a, Types.closer) Selection.t) : ('a option, t) Selection.t =
  Field.obj "closer" "Closer" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The issue or pull request that this issue was marked as a duplicate of. *)
let duplicate_of (sel : ('a, Types.issue_or_pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "duplicateOf" "IssueOrPullRequest" Field.named sel

(** The Node ID of the ClosedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The intent behind the agent's action, including rationale and confidence. *)
let intent (sel : ('a, Types.issue_update_intent) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "intent" "IssueUpdateIntent" Field.named sel

(** The HTTP path for this closed event. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The reason the issue state was changed to closed. *)
let state_reason : (Types.issue_state_reason option, t) Selection.t =
  Field.scalar "stateReason" "IssueStateReason" Field.named
    Issue_state_reason.jsont

(** The HTTP URL for this closed event. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [ClosedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ClosedEvent" sel ids
