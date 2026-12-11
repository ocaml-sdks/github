(** The object type [ProjectV2ItemStatusChangedEvent].

Represents a 'project_v2_item_status_changed' event on a given issue or pull request. *)

open Graphql_select

type t = Types.project_v2_item_status_changed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the ProjectV2ItemStatusChangedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The previous status of the project item. *)
let previous_status : (string, t) Selection.t =
  Field.scalar "previousStatus" "String" Field.(non_null named) Jsont.string

(** Project referenced by event. *)
let project (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.named sel

(** The new status of the project item. *)
let status : (string, t) Selection.t =
  Field.scalar "status" "String" Field.(non_null named) Jsont.string

(** Did this event result from workflow automation? *)
let was_automated : (bool, t) Selection.t =
  Field.scalar "wasAutomated" "Boolean" Field.(non_null named) Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2ItemStatusChangedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2ItemStatusChangedEvent" sel ids
