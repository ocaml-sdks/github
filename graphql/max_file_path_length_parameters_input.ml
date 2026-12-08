(** The input object [MaxFilePathLengthParametersInput].

Prevent commits that include file paths that exceed the specified character limit from being pushed to the commit graph. *)

open Graphql_select

type t = Types.max_file_path_length_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [max_file_path_length]: The maximum amount of characters allowed in file paths.}} *)
let make ~max_file_path_length () : t =
  Input.make
    [ Input.field "maxFilePathLength" Scalar.small_int max_file_path_length ]
