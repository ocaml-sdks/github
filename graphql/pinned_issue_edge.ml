(** The object type [PinnedIssueEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.pinned_issue_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.pinned_issue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "PinnedIssue" Field.named sel
