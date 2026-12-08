(** The object type [CheckAnnotationSpan].

An inclusive pair of positions for a check annotation. *)

open Graphql_select

type t = Types.check_annotation_span

(** End position (inclusive). *)
let end_ (sel : ('a, Types.check_annotation_position) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "end" "CheckAnnotationPosition" Field.(non_null named) sel

(** Start position (inclusive). *)
let start (sel : ('a, Types.check_annotation_position) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "start" "CheckAnnotationPosition" Field.(non_null named) sel
