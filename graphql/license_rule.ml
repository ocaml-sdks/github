(** The object type [LicenseRule].

Describes a License's conditions, permissions, and limitations *)

open Graphql_select

type t = Types.license_rule

(** A description of the rule *)
let description : (string, t) Selection.t =
  Field.scalar "description" "String" Field.(non_null named) Jsont.string

(** The machine-readable rule key *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The human-readable rule label *)
let label : (string, t) Selection.t =
  Field.scalar "label" "String" Field.(non_null named) Jsont.string
