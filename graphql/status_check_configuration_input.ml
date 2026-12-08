(** The input object [StatusCheckConfigurationInput].

Required status check *)

open Graphql_select

type t = Types.status_check_configuration_input

(** [make ()] is the input object with the fields given.

{ul
 {- [context]: The status check context name that must be present on the commit.}
 {- [integration_id]: The optional integration ID that this status check must originate from.}} *)
let make ~context ?integration_id () : t =
  Input.make
    [
      Input.field "context" Jsont.string context;
      Input.opt "integrationId" Scalar.int integration_id;
    ]

(** [clear_integration_id t] is [t] with [integrationId] set to [null]. *)
let clear_integration_id (t : t) : t = Input.clear "integrationId" t
