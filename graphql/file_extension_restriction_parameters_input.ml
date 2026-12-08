(** The input object [FileExtensionRestrictionParametersInput].

Prevent commits that include files with specified file extensions from being pushed to the commit graph. *)

open Graphql_select

type t = Types.file_extension_restriction_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [restricted_file_extensions]: The file extensions that are restricted from being pushed to the commit graph.}} *)
let make ~restricted_file_extensions () : t =
  Input.make
    [
      Input.field "restrictedFileExtensions" (Jsont.list Jsont.string)
        restricted_file_extensions;
    ]
