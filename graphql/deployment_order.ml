(** The input object [DeploymentOrder].

Ordering options for deployment connections *)

open Graphql_select

type t = Types.deployment_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order deployments by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Deployment_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
