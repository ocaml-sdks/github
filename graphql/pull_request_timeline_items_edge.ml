(** The object type [PullRequestTimelineItemsEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.pull_request_timeline_items_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.pull_request_timeline_items) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "PullRequestTimelineItems" Field.named sel
