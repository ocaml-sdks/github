(** The input object [WorkflowRunOrder].

Ways in which lists of workflow runs can be ordered upon return. *)

open Graphql_select

type t = Types.workflow_run_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field by which to order workflows.}
 {- [direction]: The direction in which to order workflow runs by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Workflow_run_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
