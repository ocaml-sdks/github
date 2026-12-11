(** The object type [ProjectCard].

A card in a project. *)

open Graphql_select

type t = Types.project_card

include (
  struct
    let column (sel : ('a, Types.project_column) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "column" "ProjectColumn" Field.named sel
  end :
    sig
      val column :
        ('a, Types.project_column) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The project column this card is associated under. A card may only belong to one project column at a time. The column field will be null if the card is created in a pending state and has yet to be associated with a column. Once cards are associated with a column, they will not become pending in the future. *)
    end)

include (
  struct
    let content (sel : ('a, Types.project_card_item) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "content" "ProjectCardItem" Field.named sel
  end :
    sig
      val content :
        ('a, Types.project_card_item) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The card content item *)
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
      (** The actor who created this card *)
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
      (** The Node ID of the ProjectCard object *)
    end)

include (
  struct
    let is_archived : (bool, t) Selection.t =
      Field.scalar "isArchived" "Boolean" Field.(non_null named) Jsont.bool
  end :
    sig
      val is_archived : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Whether the card is archived *)
    end)

include (
  struct
    let note : (string option, t) Selection.t =
      Field.scalar "note" "String" Field.named Jsont.string
  end :
    sig
      val note : (string option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The card note *)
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
      (** The project that contains this card. *)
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
      (** The HTTP path for this card *)
    end)

include (
  struct
    let state : (Types.project_card_state option, t) Selection.t =
      Field.scalar "state" "ProjectCardState" Field.named
        Project_card_state.jsont
  end :
    sig
      val state : (Types.project_card_state option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The state of ProjectCard *)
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
      (** The HTTP URL for this card *)
    end)

(** [lookup sel ids] is [sel] on the objects of type [ProjectCard] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectCard" sel ids
