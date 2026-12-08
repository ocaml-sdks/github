(** The object type [FileExtensionRestrictionParameters].

Prevent commits that include files with specified file extensions from being pushed to the commit graph. *)

open Graphql_select

type t = Types.file_extension_restriction_parameters

(** The file extensions that are restricted from being pushed to the commit graph. *)
let restricted_file_extensions : (string list, t) Selection.t =
  Field.scalar "restrictedFileExtensions" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string
