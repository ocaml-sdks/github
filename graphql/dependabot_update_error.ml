(** The object type [DependabotUpdateError].

An error produced from a Dependabot Update *)

open Graphql_select

type t = Types.dependabot_update_error

(** The body of the error *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The error code *)
let error_type : (string, t) Selection.t =
  Field.scalar "errorType" "String" Field.(non_null named) Jsont.string

(** The title of the error *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string
