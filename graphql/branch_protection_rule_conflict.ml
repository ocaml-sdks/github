(** The object type [BranchProtectionRuleConflict].

A conflict between two branch protection rules. *)

open Graphql_select

type t = Types.branch_protection_rule_conflict

(** Identifies the branch protection rule. *)
let branch_protection_rule
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "branchProtectionRule" "BranchProtectionRule" Field.named sel

(** Identifies the conflicting branch protection rule. *)
let conflicting_branch_protection_rule
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "conflictingBranchProtectionRule" "BranchProtectionRule" Field.named
    sel

(** Identifies the branch ref that has conflicting rules *)
let ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t =
  Field.obj "ref" "Ref" Field.named sel
