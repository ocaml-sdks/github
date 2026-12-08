(** The object type [UserListEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.user_list_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.user_list) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "node" "UserList" Field.named sel
