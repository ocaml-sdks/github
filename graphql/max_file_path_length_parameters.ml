(** The object type [MaxFilePathLengthParameters].

Prevent commits that include file paths that exceed the specified character limit from being pushed to the commit graph. *)

open Graphql_select

type t = Types.max_file_path_length_parameters

(** The maximum amount of characters allowed in file paths. *)
let max_file_path_length : (int, t) Selection.t =
  Field.scalar "maxFilePathLength" "Int" Field.(non_null named) Scalar.small_int
