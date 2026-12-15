(** The input object [StatusCheckConfigurationInput].

Required status check *)

open Graphql_select

type t = Types.status_check_configuration_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~context () |> clear_integration_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [context]: The status check context name that must be present on the commit.}
 {- [integration_id]: The optional integration ID that this status check must originate from.}} *)
let make ~context ?integration_id () : t =
  Input.make
    [
      Input.field "context" Jsont.string context;
      Input.opt "integrationId" Scalar.int integration_id;
    ]

(** [clear_integration_id t] is [t] with the field [integrationId] set to [null], whatever [make] gave it. This is not the same as leaving [~integration_id] out of [make]: see {!make}. *)
let clear_integration_id (t : t) : t = Input.clear "integrationId" t
