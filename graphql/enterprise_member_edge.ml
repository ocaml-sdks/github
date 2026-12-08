(** The object type [EnterpriseMemberEdge].

A User who is a member of an enterprise through one or more organizations. *)

open Graphql_select

type t = Types.enterprise_member_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.enterprise_member) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "EnterpriseMember" Field.named sel
