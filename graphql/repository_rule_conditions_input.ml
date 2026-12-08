(** The input object [RepositoryRuleConditionsInput].

Specifies the conditions required for a ruleset to evaluate *)

open Graphql_select

type t = Types.repository_rule_conditions_input

(** [make ()] is the input object with the fields given.

{ul
 {- [ref_name]: Configuration for the ref_name condition}
 {- [repository_name]: Configuration for the repository_name condition}
 {- [repository_id]: Configuration for the repository_id condition}
 {- [repository_property]: Configuration for the repository_property condition}
 {- [organization_property]: Configuration for the organization_property condition}} *)
let make ?ref_name ?repository_name ?repository_id ?repository_property
    ?organization_property () : t =
  Input.make
    [
      Input.opt "refName" Input.jsont
        (ref_name : Types.ref_name_condition_target_input option);
      Input.opt "repositoryName" Input.jsont
        (repository_name : Types.repository_name_condition_target_input option);
      Input.opt "repositoryId" Input.jsont
        (repository_id : Types.repository_id_condition_target_input option);
      Input.opt "repositoryProperty" Input.jsont
        (repository_property
          : Types.repository_property_condition_target_input option);
      Input.opt "organizationProperty" Input.jsont
        (organization_property
          : Types.organization_property_condition_target_input option);
    ]

(** [clear_ref_name t] is [t] with [refName] set to [null]. *)
let clear_ref_name (t : t) : t = Input.clear "refName" t

(** [clear_repository_name t] is [t] with [repositoryName] set to [null]. *)
let clear_repository_name (t : t) : t = Input.clear "repositoryName" t

(** [clear_repository_id t] is [t] with [repositoryId] set to [null]. *)
let clear_repository_id (t : t) : t = Input.clear "repositoryId" t

(** [clear_repository_property t] is [t] with [repositoryProperty] set to [null]. *)
let clear_repository_property (t : t) : t = Input.clear "repositoryProperty" t

(** [clear_organization_property t] is [t] with [organizationProperty] set to [null]. *)
let clear_organization_property (t : t) : t =
  Input.clear "organizationProperty" t
