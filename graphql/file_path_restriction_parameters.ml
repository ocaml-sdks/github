(** The object type [FilePathRestrictionParameters].

Prevent commits that include changes in specified file and folder paths from being pushed to the commit graph. This includes absolute paths that contain file names. *)

open Graphql_select

type t = Types.file_path_restriction_parameters

(** Files matching these patterns are allowed even when they also match a restricted path. *)
let ignored_file_paths : (string list option, t) Selection.t =
  Field.scalar "ignoredFilePaths" "String"
    Field.(list (non_null named))
    Jsont.string

(** The file paths that are restricted from being pushed to the commit graph. *)
let restricted_file_paths : (string list, t) Selection.t =
  Field.scalar "restrictedFilePaths" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string
