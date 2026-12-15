(** The input object [CustomPropertyValueInput].

The custom property name and value to be set. *)

open Graphql_select

type t = Types.custom_property_value_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~property_name () |> clear_value]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [property_name]: The name of the custom property.}
 {- [value]: The value to set for the custom property. Using a value of null will unset the property value, reverting to the default value if the property is required.}} *)
let make ~property_name ?value () : t =
  Input.make
    [
      Input.field "propertyName" Jsont.string property_name;
      Input.opt "value" Jsont.json value;
    ]

(** [clear_value t] is [t] with the field [value] set to [null], whatever [make] gave it. This is not the same as leaving [~value] out of [make]: see {!make}. *)
let clear_value (t : t) : t = Input.clear "value" t
