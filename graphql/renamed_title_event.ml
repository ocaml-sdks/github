(** The object type [RenamedTitleEvent].

Represents a 'renamed' event on a given issue or pull request *)

open Graphql_select

type t = Types.renamed_title_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the current title of the issue or pull request. *)
let current_title : (string, t) Selection.t =
  Field.scalar "currentTitle" "String" Field.(non_null named) Jsont.string

(** The Node ID of the RenamedTitleEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the previous title of the issue or pull request. *)
let previous_title : (string, t) Selection.t =
  Field.scalar "previousTitle" "String" Field.(non_null named) Jsont.string

(** Subject that was renamed. *)
let subject (sel : ('a, Types.renamed_title_subject) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subject" "RenamedTitleSubject" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [RenamedTitleEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"RenamedTitleEvent" sel ids
