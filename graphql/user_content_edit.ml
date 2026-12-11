(** The object type [UserContentEdit].

An edit on user content *)

open Graphql_select

type t = Types.user_content_edit

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the date and time when the object was deleted. *)
let deleted_at : (Ptime.t option, t) Selection.t =
  Field.scalar "deletedAt" "DateTime" Field.named Scalar.date_time

(** The actor who deleted this content *)
let deleted_by (sel : ('a, Types.actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "deletedBy" "Actor" Field.named sel

(** A summary of the changes for this edit *)
let diff : (string option, t) Selection.t =
  Field.scalar "diff" "String" Field.named Jsont.string

(** When this content was edited *)
let edited_at : (Ptime.t, t) Selection.t =
  Field.scalar "editedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who edited this content *)
let editor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "editor" "Actor" Field.named sel

(** The Node ID of the UserContentEdit object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [UserContentEdit] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"UserContentEdit" sel ids
