(** The input object [FilePathRestrictionParametersInput].

Prevent commits that include changes in specified file and folder paths from being pushed to the commit graph. This includes absolute paths that contain file names. *)

open Graphql_select

type t = Types.file_path_restriction_parameters_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~restricted_file_paths () |> clear_ignored_file_paths]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [ignored_file_paths]: Files matching these patterns are allowed even when they also match a restricted path.}
 {- [restricted_file_paths]: The file paths that are restricted from being pushed to the commit graph.}} *)
let make ?ignored_file_paths ~restricted_file_paths () : t =
  Input.make
    [
      Input.opt "ignoredFilePaths" (Jsont.list Jsont.string) ignored_file_paths;
      Input.field "restrictedFilePaths" (Jsont.list Jsont.string)
        restricted_file_paths;
    ]

(** [clear_ignored_file_paths t] is [t] with the field [ignoredFilePaths] set to [null], whatever [make] gave it. This is not the same as leaving [~ignored_file_paths] out of [make]: see {!make}. *)
let clear_ignored_file_paths (t : t) : t = Input.clear "ignoredFilePaths" t
