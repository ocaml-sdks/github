(** The object type [UnlabeledEvent].

Represents an 'unlabeled' event on a given issue or pull request. *)

open Graphql_select

type t = Types.unlabeled_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the UnlabeledEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The intent behind the agent's action, including rationale and confidence. *)
let intent (sel : ('a, Types.issue_update_intent) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "intent" "IssueUpdateIntent" Field.named sel

(** Identifies the label associated with the 'unlabeled' event. *)
let label (sel : ('a, Types.label) Selection.t) : ('a, t) Selection.t =
  Field.obj "label" "Label" Field.(non_null named) sel

(** Identifies the [Labelable] associated with the event. *)
let labelable (sel : ('a, Types.labelable) Selection.t) : ('a, t) Selection.t =
  Field.obj "labelable" "Labelable" Field.(non_null named) sel
