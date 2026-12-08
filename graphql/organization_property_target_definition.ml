(** The object type [OrganizationPropertyTargetDefinition].

A property that must match *)

open Graphql_select

type t = Types.organization_property_target_definition

(** The name of the property *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The values to match for *)
let property_values : (string list, t) Selection.t =
  Field.scalar "propertyValues" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string
