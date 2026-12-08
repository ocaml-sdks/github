(** The object type [TreeEntry].

Represents a Git tree entry. *)

open Graphql_select

type t = Types.tree_entry

(** The extension of the file *)
let extension : (string option, t) Selection.t =
  Field.scalar "extension" "String" Field.named Jsont.string

(** Whether or not this tree entry is generated *)
let is_generated : (bool, t) Selection.t =
  Field.scalar "isGenerated" "Boolean" Field.(non_null named) Jsont.bool

(** The programming language this file is written in. *)
let language (sel : ('a, Types.language) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "language" "Language" Field.named sel

(** Number of lines in the file. *)
let line_count : (int option, t) Selection.t =
  Field.scalar "lineCount" "Int" Field.named Scalar.small_int

(** Entry file mode. *)
let mode : (int, t) Selection.t =
  Field.scalar "mode" "Int" Field.(non_null named) Scalar.small_int

(** Entry file name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Entry file name. (Base64-encoded) *)
let name_raw : (Types.base64_string, t) Selection.t =
  Field.scalar "nameRaw" "Base64String"
    Field.(non_null named)
    Base64_string.jsont

(** Entry file object. *)
let object_ (sel : ('a, Types.git_object) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "object" "GitObject" Field.named sel

(** Entry file Git object ID. *)
let oid : (Types.git_object_id, t) Selection.t =
  Field.scalar "oid" "GitObjectID" Field.(non_null named) Git_object_id.jsont

(** The full path of the file. *)
let path : (string option, t) Selection.t =
  Field.scalar "path" "String" Field.named Jsont.string

(** The full path of the file. (Base64-encoded) *)
let path_raw : (Types.base64_string option, t) Selection.t =
  Field.scalar "pathRaw" "Base64String" Field.named Base64_string.jsont

(** The Repository the tree entry belongs to *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** Entry byte size *)
let size : (int64, t) Selection.t =
  Field.scalar "size" "Int" Field.(non_null named) Scalar.int

(** If the TreeEntry is for a directory occupied by a submodule project, this returns the corresponding submodule *)
let submodule (sel : ('a, Types.submodule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "submodule" "Submodule" Field.named sel

(** Entry file type. *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string
