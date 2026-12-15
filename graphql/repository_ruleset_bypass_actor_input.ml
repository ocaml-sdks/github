(** The input object [RepositoryRulesetBypassActorInput].

Specifies the attributes for a new or updated ruleset bypass actor. Exactly one of [actor_id], [repository_role_database_id], [organization_admin], [enterprise_owner], [enterprise_role_database_id], or [deploy_key] should be specified. *)

open Graphql_select

type t = Types.repository_ruleset_bypass_actor_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~bypass_mode () |> clear_actor_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_actor_id t] is [t] with the field [actorId] set to [null], whatever [make] gave it. This is not the same as leaving [~actor_id] out of [make]: see {!make}. *)
let clear_actor_id (t : t) : t = Input.clear "actorId" t

(** [clear_repository_role_database_id t] is [t] with the field [repositoryRoleDatabaseId] set to [null], whatever [make] gave it. This is not the same as leaving [~repository_role_database_id] out of [make]: see {!make}. *)
let clear_repository_role_database_id (t : t) : t =
  Input.clear "repositoryRoleDatabaseId" t

(** [clear_organization_admin t] is [t] with the field [organizationAdmin] set to [null], whatever [make] gave it. This is not the same as leaving [~organization_admin] out of [make]: see {!make}. *)
let clear_organization_admin (t : t) : t = Input.clear "organizationAdmin" t

(** [clear_enterprise_owner t] is [t] with the field [enterpriseOwner] set to [null], whatever [make] gave it. This is not the same as leaving [~enterprise_owner] out of [make]: see {!make}. *)
let clear_enterprise_owner (t : t) : t = Input.clear "enterpriseOwner" t

(** [clear_enterprise_role_database_id t] is [t] with the field [enterpriseRoleDatabaseId] set to [null], whatever [make] gave it. This is not the same as leaving [~enterprise_role_database_id] out of [make]: see {!make}. *)
let clear_enterprise_role_database_id (t : t) : t =
  Input.clear "enterpriseRoleDatabaseId" t

(** [clear_deploy_key t] is [t] with the field [deployKey] set to [null], whatever [make] gave it. This is not the same as leaving [~deploy_key] out of [make]: see {!make}. *)
let clear_deploy_key (t : t) : t = Input.clear "deployKey" t
