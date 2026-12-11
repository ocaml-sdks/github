(** The object type [ProjectV2StatusUpdate].

A status update within a project. *)

open Graphql_select

type t = Types.project_v2_status_update

(** The body of the status update. *)
let body : (string option, t) Selection.t =
  Field.scalar "body" "String" Field.named Jsont.string

(** The body of the status update rendered to HTML. *)
let body_html : (Types.html option, t) Selection.t =
  Field.scalar "bodyHTML" "HTML" Field.named Html.jsont

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who created the status update. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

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

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the ProjectV2StatusUpdate object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The project that contains this status update. *)
let project (sel : ('a, Types.project_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.(non_null named) sel

(** The start date of the status update. *)
let start_date : (Ptime.date option, t) Selection.t =
  Field.scalar "startDate" "Date" Field.named Scalar.date

(** The status of the status update. *)
let status : (Types.project_v2_status_update_status option, t) Selection.t =
  Field.scalar "status" "ProjectV2StatusUpdateStatus" Field.named
    Project_v2_status_update_status.jsont

(** The target date of the status update. *)
let target_date : (Ptime.date option, t) Selection.t =
  Field.scalar "targetDate" "Date" Field.named Scalar.date

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2StatusUpdate] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2StatusUpdate" sel ids
