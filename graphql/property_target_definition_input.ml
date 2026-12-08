(** The input object [PropertyTargetDefinitionInput].

A property that must match *)

open Graphql_select

type t = Types.property_target_definition_input

(** [make ()] is the input object with the fields given.

{ul
 {- [name]: The name of the property}
 {- [property_values]: The values to match for}
 {- [source]: The source of the property. Choose 'custom' or 'system'. Defaults to 'custom' if not specified}} *)
let make ~name ~property_values ?source () : t =
  Input.make
    [
      Input.field "name" Jsont.string name;
      Input.field "propertyValues" (Jsont.list Jsont.string) property_values;
      Input.opt "source" Jsont.string source;
    ]

(** [clear_source t] is [t] with [source] set to [null]. *)
let clear_source (t : t) : t = Input.clear "source" t
