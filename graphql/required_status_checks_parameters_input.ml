(** The input object [RequiredStatusChecksParametersInput].

Choose which status checks must pass before the ref is updated. When enabled, commits must first be pushed to another ref where the checks pass. *)

open Graphql_select

type t = Types.required_status_checks_parameters_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~required_status_checks ~strict_required_status_checks_policy () |> clear_do_not_enforce_on_create]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [do_not_enforce_on_create]: Allow repositories and branches to be created if a check would otherwise prohibit it.}
 {- [required_status_checks]: Status checks that are required.}
 {- [strict_required_status_checks_policy]: Whether pull requests targeting a matching branch must be tested with the latest code. This setting will not take effect unless at least one status check is enabled.}} *)
let make ?do_not_enforce_on_create
    ~(required_status_checks : Types.status_check_configuration_input list)
    ~strict_required_status_checks_policy () : t =
  Input.make
    [
      Input.opt "doNotEnforceOnCreate" Jsont.bool do_not_enforce_on_create;
      Input.field "requiredStatusChecks" (Jsont.list Input.jsont)
        required_status_checks;
      Input.field "strictRequiredStatusChecksPolicy" Jsont.bool
        strict_required_status_checks_policy;
    ]

(** [clear_do_not_enforce_on_create t] is [t] with the field [doNotEnforceOnCreate] set to [null], whatever [make] gave it. This is not the same as leaving [~do_not_enforce_on_create] out of [make]: see {!make}. *)
let clear_do_not_enforce_on_create (t : t) : t =
  Input.clear "doNotEnforceOnCreate" t
