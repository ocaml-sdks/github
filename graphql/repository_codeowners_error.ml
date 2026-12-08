(** The object type [RepositoryCodeownersError].

An error in a [CODEOWNERS] file. *)

open Graphql_select

type t = Types.repository_codeowners_error

(** The column number where the error occurs. *)
let column : (int, t) Selection.t =
  Field.scalar "column" "Int" Field.(non_null named) Scalar.small_int

(** A short string describing the type of error. *)
let kind : (string, t) Selection.t =
  Field.scalar "kind" "String" Field.(non_null named) Jsont.string

(** The line number where the error occurs. *)
let line : (int, t) Selection.t =
  Field.scalar "line" "Int" Field.(non_null named) Scalar.small_int

(** A complete description of the error, combining information from other fields. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** The path to the file when the error occurs. *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** The content of the line where the error occurs. *)
let source : (string, t) Selection.t =
  Field.scalar "source" "String" Field.(non_null named) Jsont.string

(** A suggestion of how to fix the error. *)
let suggestion : (string option, t) Selection.t =
  Field.scalar "suggestion" "String" Field.named Jsont.string
