(** The input object [PropertyTargetDefinitionInput].

A property that must match *)

open Graphql_select

type t = Types.property_target_definition_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~name ~property_values () |> clear_source]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_source t] is [t] with the field [source] set to [null], whatever [make] gave it. This is not the same as leaving [~source] out of [make]: see {!make}. *)
let clear_source (t : t) : t = Input.clear "source" t
