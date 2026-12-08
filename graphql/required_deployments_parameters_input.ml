(** The input object [RequiredDeploymentsParametersInput].

Choose which environments must be successfully deployed to before refs can be pushed into a ref that matches this rule. *)

open Graphql_select

type t = Types.required_deployments_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [required_deployment_environments]: The environments that must be successfully deployed to before branches can be merged.}} *)
let make ~required_deployment_environments () : t =
  Input.make
    [
      Input.field "requiredDeploymentEnvironments" (Jsont.list Jsont.string)
        required_deployment_environments;
    ]
