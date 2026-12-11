(** The object type [UserBlockedEvent].

Represents a 'user_blocked' event on a given user. *)

open Graphql_select

type t = Types.user_blocked_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Number of days that the user was blocked for. *)
let block_duration : (Types.user_block_duration, t) Selection.t =
  Field.scalar "blockDuration" "UserBlockDuration"
    Field.(non_null named)
    User_block_duration.jsont

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the UserBlockedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The user who was blocked. *)
let subject (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "subject" "User" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [UserBlockedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"UserBlockedEvent" sel ids
