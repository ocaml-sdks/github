(** The object type [StatusCheckConfiguration].

Required status check *)

open Graphql_select

type t = Types.status_check_configuration

(** The status check context name that must be present on the commit. *)
let context : (string, t) Selection.t =
  Field.scalar "context" "String" Field.(non_null named) Jsont.string

(** The optional integration ID that this status check must originate from. *)
let integration_id : (int64 option, t) Selection.t =
  Field.scalar "integrationId" "Int" Field.named Scalar.int
