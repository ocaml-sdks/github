(** The object type [RepositoryRulesetBypassActor].

A team, app or user that has the ability to bypass rules defined on a ruleset *)

open Graphql_select

type t = Types.repository_ruleset_bypass_actor

(** The actor that can bypass rules. *)
let actor (sel : ('a, Types.bypass_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "actor" "BypassActor" Field.named sel

(** The mode for the bypass actor *)
let bypass_mode :
    (Types.repository_ruleset_bypass_actor_bypass_mode option, t) Selection.t =
  Field.scalar "bypassMode" "RepositoryRulesetBypassActorBypassMode" Field.named
    Repository_ruleset_bypass_actor_bypass_mode.jsont

(** This actor represents the ability for a deploy key to bypass *)
let deploy_key : (bool, t) Selection.t =
  Field.scalar "deployKey" "Boolean" Field.(non_null named) Jsont.bool

(** This actor represents the ability for an enterprise owner to bypass *)
let enterprise_owner : (bool, t) Selection.t =
  Field.scalar "enterpriseOwner" "Boolean" Field.(non_null named) Jsont.bool

(** This actor represents the ability for an enterprise role to bypass *)
let enterprise_role : (bool, t) Selection.t =
  Field.scalar "enterpriseRole" "Boolean" Field.(non_null named) Jsont.bool

(** If the actor is an enterprise role, the enterprise role's ID that can bypass *)
let enterprise_role_database_id : (int64 option, t) Selection.t =
  Field.scalar "enterpriseRoleDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the RepositoryRulesetBypassActor object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** This actor represents the ability for an organization owner to bypass *)
let organization_admin : (bool, t) Selection.t =
  Field.scalar "organizationAdmin" "Boolean" Field.(non_null named) Jsont.bool

(** If the actor is a repository role, the repository role's ID that can bypass *)
let repository_role_database_id : (int64 option, t) Selection.t =
  Field.scalar "repositoryRoleDatabaseId" "Int" Field.named Scalar.int

(** If the actor is a repository role, the repository role's name that can bypass *)
let repository_role_name : (string option, t) Selection.t =
  Field.scalar "repositoryRoleName" "String" Field.named Jsont.string

(** Identifies the ruleset associated with the allowed actor *)
let repository_ruleset (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryRuleset" "RepositoryRuleset" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [RepositoryRulesetBypassActor] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"RepositoryRulesetBypassActor" sel ids
