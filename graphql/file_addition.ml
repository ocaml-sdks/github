(** The input object [FileAddition].

A command to add a file at the given path with the given contents as part of a commit.  Any existing file at that that path will be replaced. *)

open Graphql_select

type t = Types.file_addition

(** [make ()] is the input object with the fields given.

{ul
 {- [path]: The path in the repository where the file will be located}
 {- [contents]: The base64 encoded contents of the file}} *)
let make ~path ~contents () : t =
  Input.make
    [
      Input.field "path" Jsont.string path;
      Input.field "contents" Base64_string.jsont contents;
    ]
