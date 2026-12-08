(** The object type [MaxFileSizeParameters].

Prevent commits with individual files that exceed the specified limit from being pushed to the commit graph. *)

open Graphql_select

type t = Types.max_file_size_parameters

(** Files matching these patterns may exceed the maximum size. *)
let ignored_file_paths : (string list option, t) Selection.t =
  Field.scalar "ignoredFilePaths" "String"
    Field.(list (non_null named))
    Jsont.string

(** The maximum file size allowed in megabytes. This limit does not apply to Git Large File Storage (Git LFS). *)
let max_file_size : (int64, t) Selection.t =
  Field.scalar "maxFileSize" "Int" Field.(non_null named) Scalar.int
