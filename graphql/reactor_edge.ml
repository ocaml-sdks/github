(** The object type [ReactorEdge].

Represents an author of a reaction. *)

open Graphql_select

type t = Types.reactor_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The author of the reaction. *)
let node (sel : ('a, Types.reactor) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Reactor" Field.(non_null named) sel

(** The moment when the user made the reaction. *)
let reacted_at : (Ptime.t, t) Selection.t =
  Field.scalar "reactedAt" "DateTime" Field.(non_null named) Scalar.date_time
