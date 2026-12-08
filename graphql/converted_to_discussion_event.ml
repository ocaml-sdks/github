(** The object type [ConvertedToDiscussionEvent].

Represents a 'converted_to_discussion' event on a given issue. *)

open Graphql_select

type t = Types.converted_to_discussion_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The discussion that the issue was converted into. *)
let discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "discussion" "Discussion" Field.named sel

(** The Node ID of the ConvertedToDiscussionEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont
