(** The object type [CodeScanningParameters].

Choose which tools must provide code scanning results before the reference is updated. When configured, code scanning must be enabled and have results for both the commit and the reference being updated. *)

open Graphql_select

type t = Types.code_scanning_parameters

(** Tools that must provide code scanning results for this rule to pass. *)
let code_scanning_tools (sel : ('a, Types.code_scanning_tool) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "codeScanningTools" "CodeScanningTool"
    Field.(non_null (list (non_null named)))
    sel
