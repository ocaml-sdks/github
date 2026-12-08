(** The object type [CodeQualityParameters].

Choose which severity levels of code quality results should block pull request merges. When configured, a code quality analysis must be done on the pull request before the changes can be merged. *)

open Graphql_select

type t = Types.code_quality_parameters

(** The lowest severity level at which code quality reviews need to be resolved before commits can be merged. *)
let severity : (Types.code_quality_severity, t) Selection.t =
  Field.scalar "severity" "CodeQualitySeverity"
    Field.(non_null named)
    Code_quality_severity.jsont
