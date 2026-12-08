(** The object type [MannequinEdge].

Represents a mannequin. *)

open Graphql_select

type t = Types.mannequin_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.mannequin) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "node" "Mannequin" Field.named sel
