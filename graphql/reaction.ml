(** The object type [Reaction].

An emoji reaction to a particular piece of content. *)

open Graphql_select

type t = Types.reaction

(** Identifies the emoji reaction. *)
let content : (Types.reaction_content, t) Selection.t =
  Field.scalar "content" "ReactionContent"
    Field.(non_null named)
    Reaction_content.jsont

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the Reaction object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The reactable piece of content *)
let reactable (sel : ('a, Types.reactable) Selection.t) : ('a, t) Selection.t =
  Field.obj "reactable" "Reactable" Field.(non_null named) sel

(** Identifies the user who created this reaction. *)
let user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "user" "User" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [Reaction] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Reaction" sel ids
