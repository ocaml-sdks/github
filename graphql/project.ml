(** The object type [Project].

Projects manage issues, pull requests and notes within a project owner. *)

open Graphql_select

type t = Types.project

include (
  struct
    let body : (string option, t) Selection.t =
      Field.scalar "body" "String" Field.named Jsont.string
  end :
    sig
      val body : (string option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The project's description body. *)
    end)

include (
  struct
    let body_html : (Types.html, t) Selection.t =
      Field.scalar "bodyHTML" "HTML" Field.(non_null named) Html.jsont
  end :
    sig
      val body_html : (Types.html, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The projects description body rendered to HTML. *)
    end)

(** Indicates if the object is closed (definition of closed may depend on type) *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

include (
  struct
    let columns ?after ?before ?first ?last
        (sel : ('a, Types.project_column_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "columns" "ProjectColumnConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
          ]
        sel
  end :
    sig
      val columns :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ('a, Types.project_column_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** List of columns in the project

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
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
    let creator (sel : ('a, Types.actor) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "creator" "Actor" Field.named sel
  end :
    sig
      val creator : ('a, Types.actor) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The actor who originally created the project. *)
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
      (** The Node ID of the Project object *)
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
      (** The project's name. *)
    end)

include (
  struct
    let number : (int, t) Selection.t =
      Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int
  end :
    sig
      val number : (int, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The project's number. *)
    end)

include (
  struct
    let owner (sel : ('a, Types.project_owner) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "owner" "ProjectOwner" Field.(non_null named) sel
  end :
    sig
      val owner : ('a, Types.project_owner) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The project's owner. Currently limited to repositories, organizations, and users. *)
    end)

include (
  struct
    let pending_cards ?after ?before ?first ?last ?archived_states
        (sel : ('a, Types.project_card_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "pendingCards" "ProjectCardConnection"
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
      val pending_cards :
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
      (** List of pending cards in this project

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [archived_states]: A list of archived states to filter the cards by}} *)
    end)

include (
  struct
    let progress (sel : ('a, Types.project_progress) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "progress" "ProjectProgress" Field.(non_null named) sel
  end :
    sig
      val progress :
        ('a, Types.project_progress) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Project progress details. *)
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
      (** The HTTP path for this project *)
    end)

include (
  struct
    let state : (Types.project_state, t) Selection.t =
      Field.scalar "state" "ProjectState"
        Field.(non_null named)
        Project_state.jsont
  end :
    sig
      val state : (Types.project_state, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Whether the project is open or closed. *)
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
      (** The HTTP URL for this project *)
    end)

(** Indicates if the object can be closed by the viewer. *)
let viewer_can_close : (bool, t) Selection.t =
  Field.scalar "viewerCanClose" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be reopened by the viewer. *)
let viewer_can_reopen : (bool, t) Selection.t =
  Field.scalar "viewerCanReopen" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can update this object. *)
let viewer_can_update : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdate" "Boolean" Field.(non_null named) Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [Project] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Project" sel ids
