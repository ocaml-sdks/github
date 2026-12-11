(** The object type [MovedColumnsInProjectEvent].

Represents a 'moved_columns_in_project' event on a given issue or pull request. *)

open Graphql_select

type t = Types.moved_columns_in_project_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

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
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Identifies the primary key from the database. *)
    end)

(** The Node ID of the MovedColumnsInProjectEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

include (
  struct
    let previous_project_column_name : (string, t) Selection.t =
      Field.scalar "previousProjectColumnName" "String"
        Field.(non_null named)
        Jsont.string
  end :
    sig
      val previous_project_column_name : (string, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Column name the issue or pull request was moved from. *)
    end)

include (
  struct
    let project (sel : ('a, Types.project) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "project" "Project" Field.named sel
  end :
    sig
      val project :
        ('a, Types.project) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Project referenced by event. *)
    end)

include (
  struct
    let project_card (sel : ('a, Types.project_card) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "projectCard" "ProjectCard" Field.named sel
  end :
    sig
      val project_card :
        ('a, Types.project_card) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Project card referenced by this project event. *)
    end)

include (
  struct
    let project_column_name : (string, t) Selection.t =
      Field.scalar "projectColumnName" "String"
        Field.(non_null named)
        Jsont.string
  end :
    sig
      val project_column_name : (string, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Column name the issue or pull request was moved to. *)
    end)

(** [lookup sel ids] is [sel] on the objects of type [MovedColumnsInProjectEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MovedColumnsInProjectEvent" sel ids
