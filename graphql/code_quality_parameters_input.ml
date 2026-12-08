(** The input object [CodeQualityParametersInput].

Choose which severity levels of code quality results should block pull request merges. When configured, a code quality analysis must be done on the pull request before the changes can be merged. *)

open Graphql_select

type t = Types.code_quality_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [severity]: The lowest severity level at which code quality reviews need to be resolved before commits can be merged.}} *)
let make ~severity () : t =
  Input.make [ Input.field "severity" Code_quality_severity.jsont severity ]
