(** The object type [IssueFieldValueEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.issue_field_value_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.issue_field_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "IssueFieldValue" Field.named sel
