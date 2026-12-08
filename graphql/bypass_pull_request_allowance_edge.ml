(** The object type [BypassPullRequestAllowanceEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.bypass_pull_request_allowance_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.bypass_pull_request_allowance) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "BypassPullRequestAllowance" Field.named sel
