(** The object type [BypassForcePushAllowance].

A user, team, or app who has the ability to bypass a force push requirement on a protected branch. *)

open Graphql_select

type t = Types.bypass_force_push_allowance

(** The actor that can force push. *)
let actor (sel : ('a, Types.branch_actor_allowance_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "actor" "BranchActorAllowanceActor" Field.named sel

(** Identifies the branch protection rule associated with the allowed user, team, or app. *)
let branch_protection_rule
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "branchProtectionRule" "BranchProtectionRule" Field.named sel

(** The Node ID of the BypassForcePushAllowance object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont
