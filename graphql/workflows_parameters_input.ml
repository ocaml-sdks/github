(** The input object [WorkflowsParametersInput].

Require all changes made to a targeted branch to pass the specified workflows before they can be merged. *)

open Graphql_select

type t = Types.workflows_parameters_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~workflows () |> clear_do_not_enforce_on_create]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [do_not_enforce_on_create]: Allow repositories and branches to be created if a check would otherwise prohibit it.}
 {- [workflows]: Workflows that must pass for this rule to pass.}} *)
let make ?do_not_enforce_on_create
    ~(workflows : Types.workflow_file_reference_input list) () : t =
  Input.make
    [
      Input.opt "doNotEnforceOnCreate" Jsont.bool do_not_enforce_on_create;
      Input.field "workflows" (Jsont.list Input.jsont) workflows;
    ]

(** [clear_do_not_enforce_on_create t] is [t] with the field [doNotEnforceOnCreate] set to [null], whatever [make] gave it. This is not the same as leaving [~do_not_enforce_on_create] out of [make]: see {!make}. *)
let clear_do_not_enforce_on_create (t : t) : t =
  Input.clear "doNotEnforceOnCreate" t
