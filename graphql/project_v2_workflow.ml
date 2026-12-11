(** The object type [ProjectV2Workflow].

A workflow inside a project. *)

open Graphql_select

type t = Types.project_v2_workflow

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

include (
  struct
    let database_id : (int64 option, t) Selection.t =
      Field.scalar "databaseId" "Int" Field.named Scalar.int
  end :
    sig
      val database_id : (int64 option, t) Selection.t
      [@@ocaml.deprecated
        "`databaseId` will be removed because it does not support 64-bit \
         signed integer identifiers. Use `fullDatabaseId` instead. Removal on \
         2025-04-01 UTC."]
      (** Identifies the primary key from the database. *)
    end)

(** Whether the workflow is enabled. *)
let enabled : (bool, t) Selection.t =
  Field.scalar "enabled" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the ProjectV2Workflow object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the workflow. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The number of the workflow. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** The project that contains this workflow. *)
let project (sel : ('a, Types.project_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2Workflow] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2Workflow" sel ids
