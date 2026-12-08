(** The object type [StarredRepositoryEdge].

Represents a starred repository. *)

open Graphql_select

type t = Types.starred_repository_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

let node (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Repository" Field.(non_null named) sel

(** Identifies when the item was starred. *)
let starred_at : (Ptime.t, t) Selection.t =
  Field.scalar "starredAt" "DateTime" Field.(non_null named) Scalar.date_time
