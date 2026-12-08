(** The object type [GistFile].

A file in a gist. *)

open Graphql_select

type t = Types.gist_file

(** The file name encoded to remove characters that are invalid in URL paths. *)
let encoded_name : (string option, t) Selection.t =
  Field.scalar "encodedName" "String" Field.named Jsont.string

(** The gist file encoding. *)
let encoding : (string option, t) Selection.t =
  Field.scalar "encoding" "String" Field.named Jsont.string

(** The file extension from the file name. *)
let extension : (string option, t) Selection.t =
  Field.scalar "extension" "String" Field.named Jsont.string

(** Indicates if this file is an image. *)
let is_image : (bool, t) Selection.t =
  Field.scalar "isImage" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the file's contents were truncated. *)
let is_truncated : (bool, t) Selection.t =
  Field.scalar "isTruncated" "Boolean" Field.(non_null named) Jsont.bool

(** The programming language this file is written in. *)
let language (sel : ('a, Types.language) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "language" "Language" Field.named sel

(** The gist file name. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The gist file size in bytes. *)
let size : (int64 option, t) Selection.t =
  Field.scalar "size" "Int" Field.named Scalar.int

(** UTF8 text data or null if the file is binary

{ul
 {- [truncate]: Optionally truncate the returned file to this length.}} *)
let text ?truncate () : (string option, t) Selection.t =
  Field.scalar "text" "String" Field.named
    ~args:[ Field.opt "truncate" "Int" Scalar.small_int truncate ]
    Jsont.string
