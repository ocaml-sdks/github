(** The input object [FileDeletion].

A command to delete the file at the given path as part of a commit. *)

open Graphql_select

type t = Types.file_deletion

(** [make ()] is the input object with the fields given.

{ul
 {- [path]: The path to delete}} *)
let make ~path () : t = Input.make [ Input.field "path" Jsont.string path ]
