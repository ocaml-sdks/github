(** The object type [CommitCommentEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.commit_comment_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.commit_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "CommitComment" Field.named sel
