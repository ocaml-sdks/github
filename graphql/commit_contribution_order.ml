(** The input object [CommitContributionOrder].

Ordering options for commit contribution connections. *)

open Graphql_select

type t = Types.commit_contribution_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field by which to order commit contributions.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Commit_contribution_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
