(** The object type [IssueFieldChangedEvent].

Represents a 'issue_field_changed' event on a given issue. *)

open Graphql_select

type t = Types.issue_field_changed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the IssueFieldChangedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The intent behind the agent's action, including rationale and confidence. *)
let intent (sel : ('a, Types.issue_update_intent) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "intent" "IssueUpdateIntent" Field.named sel

(** The issue field changed. *)
let issue_field (sel : ('a, Types.issue_fields) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueField" "IssueFields" Field.named sel

(** The new color if it is a single-select field. *)
let new_color : (string option, t) Selection.t =
  Field.scalar "newColor" "String" Field.named Jsont.string

(** The new options for option-backed fields; single-select returns one option and multi-select returns many. *)
let new_options (sel : ('a, Types.issue_field_timeline_option) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "newOptions" "IssueFieldTimelineOption"
    Field.(list (non_null named))
    sel

(** The new value of the field. *)
let new_value : (string option, t) Selection.t =
  Field.scalar "newValue" "String" Field.named Jsont.string

(** The previous color if it was a single-select field. *)
let previous_color : (string option, t) Selection.t =
  Field.scalar "previousColor" "String" Field.named Jsont.string

(** The previous options for option-backed fields; single-select returns one option and multi-select returns many. *)
let previous_options (sel : ('a, Types.issue_field_timeline_option) Selection.t)
    : ('a list option, t) Selection.t =
  Field.obj "previousOptions" "IssueFieldTimelineOption"
    Field.(list (non_null named))
    sel

(** The previous value of the field. *)
let previous_value : (string option, t) Selection.t =
  Field.scalar "previousValue" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [IssueFieldChangedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueFieldChangedEvent" sel ids
