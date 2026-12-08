(** The object type [ReviewDismissalAllowance].

A user, team, or app who has the ability to dismiss a review on a protected branch. *)

open Graphql_select

type t = Types.review_dismissal_allowance

(** The actor that can dismiss. *)
let actor (sel : ('a, Types.review_dismissal_allowance_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "actor" "ReviewDismissalAllowanceActor" Field.named sel

(** Identifies the branch protection rule associated with the allowed user, team, or app. *)
let branch_protection_rule
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "branchProtectionRule" "BranchProtectionRule" Field.named sel

(** The Node ID of the ReviewDismissalAllowance object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont
