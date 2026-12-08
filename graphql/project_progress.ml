(** The object type [ProjectProgress].

Project progress stats. *)

open Graphql_select

type t = Types.project_progress

include (
  struct
    let done_count : (int, t) Selection.t =
      Field.scalar "doneCount" "Int" Field.(non_null named) Scalar.small_int
  end :
    sig
      val done_count : (int, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The number of done cards. *)
    end)

include (
  struct
    let done_percentage : (float, t) Selection.t =
      Field.scalar "donePercentage" "Float" Field.(non_null named) Jsont.number
  end :
    sig
      val done_percentage : (float, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The percentage of done cards. *)
    end)

include (
  struct
    let enabled : (bool, t) Selection.t =
      Field.scalar "enabled" "Boolean" Field.(non_null named) Jsont.bool
  end :
    sig
      val enabled : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Whether progress tracking is enabled and cards with purpose exist for this project *)
    end)

include (
  struct
    let in_progress_count : (int, t) Selection.t =
      Field.scalar "inProgressCount" "Int"
        Field.(non_null named)
        Scalar.small_int
  end :
    sig
      val in_progress_count : (int, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The number of in-progress cards. *)
    end)

include (
  struct
    let in_progress_percentage : (float, t) Selection.t =
      Field.scalar "inProgressPercentage" "Float"
        Field.(non_null named)
        Jsont.number
  end :
    sig
      val in_progress_percentage : (float, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The percentage of in-progress cards. *)
    end)

include (
  struct
    let todo_count : (int, t) Selection.t =
      Field.scalar "todoCount" "Int" Field.(non_null named) Scalar.small_int
  end :
    sig
      val todo_count : (int, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The number of to do cards. *)
    end)

include (
  struct
    let todo_percentage : (float, t) Selection.t =
      Field.scalar "todoPercentage" "Float" Field.(non_null named) Jsont.number
  end :
    sig
      val todo_percentage : (float, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The percentage of to do cards. *)
    end)
