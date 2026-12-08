(** The object type [RepositoryRuleConditions].

Set of conditions that determine if a ruleset will evaluate *)

open Graphql_select

type t = Types.repository_rule_conditions

(** Configuration for the organization_property condition *)
let organization_property
    (sel : ('a, Types.organization_property_condition_target) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "organizationProperty" "OrganizationPropertyConditionTarget"
    Field.named sel

(** Configuration for the ref_name condition *)
let ref_name (sel : ('a, Types.ref_name_condition_target) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "refName" "RefNameConditionTarget" Field.named sel

(** Configuration for the repository_id condition *)
let repository_id (sel : ('a, Types.repository_id_condition_target) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "repositoryId" "RepositoryIdConditionTarget" Field.named sel

(** Configuration for the repository_name condition *)
let repository_name
    (sel : ('a, Types.repository_name_condition_target) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryName" "RepositoryNameConditionTarget" Field.named sel

(** Configuration for the repository_property condition *)
let repository_property
    (sel : ('a, Types.repository_property_condition_target) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryProperty" "RepositoryPropertyConditionTarget" Field.named
    sel
