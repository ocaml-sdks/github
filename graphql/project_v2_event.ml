(** The interface [ProjectV2Event].

Represents an event related to a project on the timeline of an issue or pull request. *)

open Graphql_select

type t = Types.project_v2_event

(** Project referenced by event. *)
let project (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.named sel

(** Did this event result from workflow automation? *)
let was_automated : (bool, t) Selection.t =
  Field.scalar "wasAutomated" "Boolean" Field.(non_null named) Jsont.bool

(** [on_added_to_project_v2_event sel] is [sel] on the objects of type [AddedToProjectV2Event], and [None] on the others. *)
let on_added_to_project_v2_event
    (sel : ('a, Types.added_to_project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AddedToProjectV2Event" [ "AddedToProjectV2Event" ] sel

(** [on_converted_from_draft_event sel] is [sel] on the objects of type [ConvertedFromDraftEvent], and [None] on the others. *)
let on_converted_from_draft_event
    (sel : ('a, Types.converted_from_draft_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ConvertedFromDraftEvent" [ "ConvertedFromDraftEvent" ] sel

(** [on_project_v2_item_status_changed_event sel] is [sel] on the objects of type [ProjectV2ItemStatusChangedEvent], and [None] on the others. *)
let on_project_v2_item_status_changed_event
    (sel : ('a, Types.project_v2_item_status_changed_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemStatusChangedEvent"
    [ "ProjectV2ItemStatusChangedEvent" ]
    sel

(** [on_removed_from_project_v2_event sel] is [sel] on the objects of type [RemovedFromProjectV2Event], and [None] on the others. *)
let on_removed_from_project_v2_event
    (sel : ('a, Types.removed_from_project_v2_event) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RemovedFromProjectV2Event" [ "RemovedFromProjectV2Event" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "AddedToProjectV2Event";
      "ConvertedFromDraftEvent";
      "ProjectV2ItemStatusChangedEvent";
      "RemovedFromProjectV2Event";
    ]
    sel
