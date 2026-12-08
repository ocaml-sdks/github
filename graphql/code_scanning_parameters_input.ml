(** The input object [CodeScanningParametersInput].

Choose which tools must provide code scanning results before the reference is updated. When configured, code scanning must be enabled and have results for both the commit and the reference being updated. *)

open Graphql_select

type t = Types.code_scanning_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [code_scanning_tools]: Tools that must provide code scanning results for this rule to pass.}} *)
let make ~(code_scanning_tools : Types.code_scanning_tool_input list) () : t =
  Input.make
    [
      Input.field "codeScanningTools" (Jsont.list Input.jsont)
        code_scanning_tools;
    ]
