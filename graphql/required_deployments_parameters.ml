(** The object type [RequiredDeploymentsParameters].

Choose which environments must be successfully deployed to before refs can be pushed into a ref that matches this rule. *)

open Graphql_select

type t = Types.required_deployments_parameters

(** The environments that must be successfully deployed to before branches can be merged. *)
let required_deployment_environments : (string list, t) Selection.t =
  Field.scalar "requiredDeploymentEnvironments" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string
