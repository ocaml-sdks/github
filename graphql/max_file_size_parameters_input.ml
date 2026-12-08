(** The input object [MaxFileSizeParametersInput].

Prevent commits with individual files that exceed the specified limit from being pushed to the commit graph. *)

open Graphql_select

type t = Types.max_file_size_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [ignored_file_paths]: Files matching these patterns may exceed the maximum size.}
 {- [max_file_size]: The maximum file size allowed in megabytes. This limit does not apply to Git Large File Storage (Git LFS).}} *)
let make ?ignored_file_paths ~max_file_size () : t =
  Input.make
    [
      Input.opt "ignoredFilePaths" (Jsont.list Jsont.string) ignored_file_paths;
      Input.field "maxFileSize" Scalar.int max_file_size;
    ]

(** [clear_ignored_file_paths t] is [t] with [ignoredFilePaths] set to [null]. *)
let clear_ignored_file_paths (t : t) : t = Input.clear "ignoredFilePaths" t
