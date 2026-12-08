(** The object type [CWE].

A common weakness enumeration *)

open Graphql_select

type t = Types.cwe

(** The id of the CWE *)
let cwe_id : (string, t) Selection.t =
  Field.scalar "cweId" "String" Field.(non_null named) Jsont.string

(** A detailed description of this CWE *)
let description : (string, t) Selection.t =
  Field.scalar "description" "String" Field.(non_null named) Jsont.string

(** The Node ID of the CWE object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of this CWE *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
