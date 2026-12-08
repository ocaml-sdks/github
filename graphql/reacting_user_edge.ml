(** The object type [ReactingUserEdge].

Represents a user that's made a reaction. *)

open Graphql_select

type t = Types.reacting_user_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

let node (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "User" Field.(non_null named) sel

(** The moment when the user made the reaction. *)
let reacted_at : (Ptime.t, t) Selection.t =
  Field.scalar "reactedAt" "DateTime" Field.(non_null named) Scalar.date_time
