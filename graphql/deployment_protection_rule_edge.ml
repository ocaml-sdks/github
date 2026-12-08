(** The object type [DeploymentProtectionRuleEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.deployment_protection_rule_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.deployment_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "DeploymentProtectionRule" Field.named sel
