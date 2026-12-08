(** The object type [AssignedEvent].

Represents an 'assigned' event on any assignable object. *)

open Graphql_select

type t = Types.assigned_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the assignable associated with the event. *)
let assignable (sel : ('a, Types.assignable) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "assignable" "Assignable" Field.(non_null named) sel

(** Identifies the user or mannequin that was assigned. *)
let assignee (sel : ('a, Types.assignee) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "assignee" "Assignee" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the AssignedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The intent behind the agent's action, including rationale and confidence. *)
let intent (sel : ('a, Types.issue_update_intent) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "intent" "IssueUpdateIntent" Field.named sel

include (
  struct
    let user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
      Field.obj "user" "User" Field.named sel
  end :
    sig
      val user : ('a, Types.user) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Assignees can now be mannequins. Use the `assignee` field instead. \
         Removal on 2020-01-01 UTC."]
      (** Identifies the user who was assigned. *)
    end)
