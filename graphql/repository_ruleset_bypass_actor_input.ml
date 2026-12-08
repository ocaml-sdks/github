(** The input object [RepositoryRulesetBypassActorInput].

Specifies the attributes for a new or updated ruleset bypass actor. Exactly one of [actor_id], [repository_role_database_id], [organization_admin], [enterprise_owner], [enterprise_role_database_id], or [deploy_key] should be specified. *)

open Graphql_select

type t = Types.repository_ruleset_bypass_actor_input

(** [make ()] is the input object with the fields given.

{ul
 {- [actor_id]: For Team, Integration and User bypasses, the Team, Integration, or User ID}
 {- [repository_role_database_id]: For role bypasses, the role database ID}
 {- [organization_admin]: For organization owner bypasses, true}
 {- [enterprise_owner]: For enterprise owner bypasses, true}
 {- [enterprise_role_database_id]: For enterprise role bypasses, the enterprise role database ID. NOTE: This bypass actor is in beta.}
 {- [deploy_key]: For deploy key bypasses, true. Can only use ALWAYS as the bypass mode}
 {- [bypass_mode]: The bypass mode for this actor.}} *)
let make ?actor_id ?repository_role_database_id ?organization_admin
    ?enterprise_owner ?enterprise_role_database_id ?deploy_key ~bypass_mode () :
    t =
  Input.make
    [
      Input.opt "actorId" Id.jsont actor_id;
      Input.opt "repositoryRoleDatabaseId" Scalar.int
        repository_role_database_id;
      Input.opt "organizationAdmin" Jsont.bool organization_admin;
      Input.opt "enterpriseOwner" Jsont.bool enterprise_owner;
      Input.opt "enterpriseRoleDatabaseId" Scalar.big_int
        enterprise_role_database_id;
      Input.opt "deployKey" Jsont.bool deploy_key;
      Input.field "bypassMode" Repository_ruleset_bypass_actor_bypass_mode.jsont
        bypass_mode;
    ]

(** [clear_actor_id t] is [t] with [actorId] set to [null]. *)
let clear_actor_id (t : t) : t = Input.clear "actorId" t

(** [clear_repository_role_database_id t] is [t] with [repositoryRoleDatabaseId] set to [null]. *)
let clear_repository_role_database_id (t : t) : t =
  Input.clear "repositoryRoleDatabaseId" t

(** [clear_organization_admin t] is [t] with [organizationAdmin] set to [null]. *)
let clear_organization_admin (t : t) : t = Input.clear "organizationAdmin" t

(** [clear_enterprise_owner t] is [t] with [enterpriseOwner] set to [null]. *)
let clear_enterprise_owner (t : t) : t = Input.clear "enterpriseOwner" t

(** [clear_enterprise_role_database_id t] is [t] with [enterpriseRoleDatabaseId] set to [null]. *)
let clear_enterprise_role_database_id (t : t) : t =
  Input.clear "enterpriseRoleDatabaseId" t

(** [clear_deploy_key t] is [t] with [deployKey] set to [null]. *)
let clear_deploy_key (t : t) : t = Input.clear "deployKey" t
