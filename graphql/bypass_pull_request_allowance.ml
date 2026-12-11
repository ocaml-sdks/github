(** The object type [BypassPullRequestAllowance].

A user, team, or app who has the ability to bypass a pull request requirement on a protected branch. *)

open Graphql_select

type t = Types.bypass_pull_request_allowance

(** The actor that can bypass. *)
let actor (sel : ('a, Types.branch_actor_allowance_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "actor" "BranchActorAllowanceActor" Field.named sel

(** Identifies the branch protection rule associated with the allowed user, team, or app. *)
let branch_protection_rule
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "branchProtectionRule" "BranchProtectionRule" Field.named sel

(** The Node ID of the BypassPullRequestAllowance object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** [lookup sel ids] is [sel] on the objects of type [BypassPullRequestAllowance] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"BypassPullRequestAllowance" sel ids
