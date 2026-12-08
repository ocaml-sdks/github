(** The object type [OrganizationPropertyConditionTarget].

Parameters to be used for the organization_property condition *)

open Graphql_select

type t = Types.organization_property_condition_target

(** Array of organization properties that must not match. *)
let exclude
    (sel : ('a, Types.organization_property_target_definition) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "exclude" "OrganizationPropertyTargetDefinition"
    Field.(non_null (list (non_null named)))
    sel

(** Array of organization properties that must match *)
let include_
    (sel : ('a, Types.organization_property_target_definition) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "include" "OrganizationPropertyTargetDefinition"
    Field.(non_null (list (non_null named)))
    sel
