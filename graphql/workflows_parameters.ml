(** The object type [WorkflowsParameters].

Require all changes made to a targeted branch to pass the specified workflows before they can be merged. *)

open Graphql_select

type t = Types.workflows_parameters

(** Allow repositories and branches to be created if a check would otherwise prohibit it. *)
let do_not_enforce_on_create : (bool, t) Selection.t =
  Field.scalar "doNotEnforceOnCreate" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Workflows that must pass for this rule to pass. *)
let workflows (sel : ('a, Types.workflow_file_reference) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "workflows" "WorkflowFileReference"
    Field.(non_null (list (non_null named)))
    sel
