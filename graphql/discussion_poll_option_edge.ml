(** The object type [DiscussionPollOptionEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.discussion_poll_option_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.discussion_poll_option) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "DiscussionPollOption" Field.named sel
