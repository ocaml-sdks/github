(** The input object [PullRequestOrder].

Ways in which lists of issues can be ordered upon return. *)

open Graphql_select

type t = Types.pull_request_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order pull requests by.}
 {- [direction]: The direction in which to order pull requests by the specified field.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Pull_request_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
