(** The object type [BranchProtectionRuleEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.branch_protection_rule_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "BranchProtectionRule" Field.named sel
