(** The object type [ProjectColumn].

A column inside a project. *)

open Graphql_select

type t = Types.project_column

include (
  struct
    let cards ?after ?before ?first ?last ?archived_states
        (sel : ('a, Types.project_card_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "cards" "ProjectCardConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
            Field.opt "archivedStates" "[ProjectCardArchivedState]"
              (Jsont.list Project_card_archived_state.jsont)
              archived_states;
          ]
        sel
  end :
    sig
      val cards :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ?archived_states:Types.project_card_archived_state list ->
        ('a, Types.project_card_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** List of cards in the column

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [archived_states]: A list of archived states to filter the cards by}} *)
    end)

include (
  struct
    let created_at : (Ptime.t, t) Selection.t =
      Field.scalar "createdAt" "DateTime"
        Field.(non_null named)
        Scalar.date_time
  end :
    sig
      val created_at : (Ptime.t, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Identifies the date and time when the object was created. *)
    end)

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

include (
  struct
    let id : (t Id.t, t) Selection.t =
      Field.scalar "id" "ID" Field.(non_null named) Id.jsont
  end :
    sig
      val id : (t Id.t, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The Node ID of the ProjectColumn object *)
    end)

include (
  struct
    let name : (string, t) Selection.t =
      Field.scalar "name" "String" Field.(non_null named) Jsont.string
  end :
    sig
      val name : (string, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The project column's name. *)
    end)

include (
  struct
    let project (sel : ('a, Types.project) Selection.t) : ('a, t) Selection.t =
      Field.obj "project" "Project" Field.(non_null named) sel
  end :
    sig
      val project : ('a, Types.project) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The project that contains this column. *)
    end)

include (
  struct
    let purpose : (Types.project_column_purpose option, t) Selection.t =
      Field.scalar "purpose" "ProjectColumnPurpose" Field.named
        Project_column_purpose.jsont
  end :
    sig
      val purpose : (Types.project_column_purpose option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The semantic purpose of the column *)
    end)

include (
  struct
    let resource_path : (Types.uri, t) Selection.t =
      Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont
  end :
    sig
      val resource_path : (Types.uri, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The HTTP path for this project column *)
    end)

include (
  struct
    let updated_at : (Ptime.t, t) Selection.t =
      Field.scalar "updatedAt" "DateTime"
        Field.(non_null named)
        Scalar.date_time
  end :
    sig
      val updated_at : (Ptime.t, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Identifies the date and time when the object was last updated. *)
    end)

include (
  struct
    let url : (Types.uri, t) Selection.t =
      Field.scalar "url" "URI" Field.(non_null named) Uri.jsont
  end :
    sig
      val url : (Types.uri, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The HTTP URL for this project column *)
    end)

(** [lookup sel ids] is [sel] on the objects of type [ProjectColumn] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectColumn" sel ids
