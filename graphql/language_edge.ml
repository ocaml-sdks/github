(** The object type [LanguageEdge].

Represents the language of a repository. *)

open Graphql_select

type t = Types.language_edge

let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

let node (sel : ('a, Types.language) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Language" Field.(non_null named) sel

(** The number of bytes of code written in the language. *)
let size : (int64, t) Selection.t =
  Field.scalar "size" "Int" Field.(non_null named) Scalar.int
