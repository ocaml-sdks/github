(** The object type [RepositoryCustomProperty].

A repository custom property. *)

open Graphql_select

type t = Types.repository_custom_property

(** The allowed values for the custom property. Required if [value_type] is [single_select] or [multi_select]. *)
let allowed_values : (string list option, t) Selection.t =
  Field.scalar "allowedValues" "String"
    Field.(list (non_null named))
    Jsont.string

(** The default value of the custom property, if the property is [required]. *)
let default_value : (Jsont.json option, t) Selection.t =
  Field.scalar "defaultValue" "CustomPropertyValue" Field.named Jsont.json

(** The description of the custom property. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The Node ID of the RepositoryCustomProperty object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the custom property. *)
let property_name : (string, t) Selection.t =
  Field.scalar "propertyName" "String" Field.(non_null named) Jsont.string

(** The regex pattern that the value of the custom property must match, if the [value_type] is [string]. *)
let regex : (string option, t) Selection.t =
  Field.scalar "regex" "String" Field.named Jsont.string

(** Whether this repository custom property requires explicit values. *)
let require_explicit_values : (bool option, t) Selection.t =
  Field.scalar "requireExplicitValues" "Boolean" Field.named Jsont.bool

(** Whether the custom property is required. *)
let required : (bool option, t) Selection.t =
  Field.scalar "required" "Boolean" Field.named Jsont.bool

(** The source type of the custom property. *)
let source (sel : ('a, Types.custom_property_source) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "source" "CustomPropertySource" Field.(non_null named) sel

(** The value type of the custom property. *)
let value_type : (Types.custom_property_value_type, t) Selection.t =
  Field.scalar "valueType" "CustomPropertyValueType"
    Field.(non_null named)
    Custom_property_value_type.jsont

(** Who can edit the values of this repository custom property. *)
let values_editable_by :
    (Types.repository_custom_property_values_editable_by, t) Selection.t =
  Field.scalar "valuesEditableBy" "RepositoryCustomPropertyValuesEditableBy"
    Field.(non_null named)
    Repository_custom_property_values_editable_by.jsont

(** [lookup sel ids] is [sel] on the objects of type [RepositoryCustomProperty] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"RepositoryCustomProperty" sel ids
