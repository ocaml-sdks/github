(** The input object [CustomPropertyValueInput].

The custom property name and value to be set. *)

open Graphql_select

type t = Types.custom_property_value_input

(** [make ()] is the input object with the fields given.

{ul
 {- [property_name]: The name of the custom property.}
 {- [value]: The value to set for the custom property. Using a value of null will unset the property value, reverting to the default value if the property is required.}} *)
let make ~property_name ?value () : t =
  Input.make
    [
      Input.field "propertyName" Jsont.string property_name;
      Input.opt "value" Jsont.json value;
    ]

(** [clear_value t] is [t] with [value] set to [null]. *)
let clear_value (t : t) : t = Input.clear "value" t
