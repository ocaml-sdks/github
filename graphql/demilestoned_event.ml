(** The object type [DemilestonedEvent].

Represents a 'demilestoned' event on a given issue or pull request. *)

open Graphql_select

type t = Types.demilestoned_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the DemilestonedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the milestone title associated with the 'demilestoned' event. *)
let milestone_title : (string, t) Selection.t =
  Field.scalar "milestoneTitle" "String" Field.(non_null named) Jsont.string

(** Object referenced by event. *)
let subject (sel : ('a, Types.milestone_item) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "subject" "MilestoneItem" Field.(non_null named) sel
