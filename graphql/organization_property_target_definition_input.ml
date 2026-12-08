(** The input object [OrganizationPropertyTargetDefinitionInput].

A property that must match *)

open Graphql_select

type t = Types.organization_property_target_definition_input

(** [make ()] is the input object with the fields given.

{ul
 {- [name]: The name of the property}
 {- [property_values]: The values to match for}} *)
let make ~name ~property_values () : t =
  Input.make
    [
      Input.field "name" Jsont.string name;
      Input.field "propertyValues" (Jsont.list Jsont.string) property_values;
    ]
