(** The object type [RepositoryCustomPropertyValue].

A value associated with a repository custom property. *)

open Graphql_select

type t = Types.repository_custom_property_value

(** The name of the custom property. *)
let property_name : (string, t) Selection.t =
  Field.scalar "propertyName" "String" Field.(non_null named) Jsont.string

(** The value of the custom property. *)
let value : (Jsont.json, t) Selection.t =
  Field.scalar "value" "CustomPropertyValue" Field.(non_null named) Jsont.json
