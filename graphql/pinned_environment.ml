(** The object type [PinnedEnvironment].

Represents a pinned environment on a given repository *)

open Graphql_select

type t = Types.pinned_environment

(** Identifies the date and time when the pinned environment was created *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** Identifies the environment associated. *)
let environment (sel : ('a, Types.environment) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "environment" "Environment" Field.(non_null named) sel

(** The Node ID of the PinnedEnvironment object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the position of the pinned environment. *)
let position : (int, t) Selection.t =
  Field.scalar "position" "Int" Field.(non_null named) Scalar.small_int

(** The repository that this environment was pinned to. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [PinnedEnvironment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PinnedEnvironment" sel ids
