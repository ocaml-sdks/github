(** The object type [CheckAnnotationPosition].

A character position in a check annotation. *)

open Graphql_select

type t = Types.check_annotation_position

(** Column number (1 indexed). *)
let column : (int option, t) Selection.t =
  Field.scalar "column" "Int" Field.named Scalar.small_int

(** Line number (1 indexed). *)
let line : (int, t) Selection.t =
  Field.scalar "line" "Int" Field.(non_null named) Scalar.small_int
