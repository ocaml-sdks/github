(** The object type [ExternalIdentityAttribute].

An attribute for the External Identity attributes collection *)

open Graphql_select

type t = Types.external_identity_attribute

(** The attribute metadata as JSON *)
let metadata : (string option, t) Selection.t =
  Field.scalar "metadata" "String" Field.named Jsont.string

(** The attribute name *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The attribute value *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string
