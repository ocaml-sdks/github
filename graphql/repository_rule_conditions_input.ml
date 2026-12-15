(** The input object [RepositoryRuleConditionsInput].

Specifies the conditions required for a ruleset to evaluate *)

open Graphql_select

type t = Types.repository_rule_conditions_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_ref_name]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_ref_name t] is [t] with the field [refName] set to [null], whatever [make] gave it. This is not the same as leaving [~ref_name] out of [make]: see {!make}. *)
let clear_ref_name (t : t) : t = Input.clear "refName" t

(** [clear_repository_name t] is [t] with the field [repositoryName] set to [null], whatever [make] gave it. This is not the same as leaving [~repository_name] out of [make]: see {!make}. *)
let clear_repository_name (t : t) : t = Input.clear "repositoryName" t

(** [clear_repository_id t] is [t] with the field [repositoryId] set to [null], whatever [make] gave it. This is not the same as leaving [~repository_id] out of [make]: see {!make}. *)
let clear_repository_id (t : t) : t = Input.clear "repositoryId" t

(** [clear_repository_property t] is [t] with the field [repositoryProperty] set to [null], whatever [make] gave it. This is not the same as leaving [~repository_property] out of [make]: see {!make}. *)
let clear_repository_property (t : t) : t = Input.clear "repositoryProperty" t

(** [clear_organization_property t] is [t] with the field [organizationProperty] set to [null], whatever [make] gave it. This is not the same as leaving [~organization_property] out of [make]: see {!make}. *)
let clear_organization_property (t : t) : t =
  Input.clear "organizationProperty" t
