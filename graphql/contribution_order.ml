(** The input object [ContributionOrder].

Ordering options for contribution connections. *)

open Graphql_select

type t = Types.contribution_order

(** [make ()] is the input object with the fields given.

{ul
 {- [direction]: The ordering direction.}} *)
let make ~direction () : t =
  Input.make [ Input.field "direction" Order_direction.jsont direction ]
