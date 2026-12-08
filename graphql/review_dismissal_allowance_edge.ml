(** The object type [ReviewDismissalAllowanceEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.review_dismissal_allowance_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.review_dismissal_allowance) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "ReviewDismissalAllowance" Field.named sel
