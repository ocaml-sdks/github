(** The input object [VerifiableDomainOrder].

Ordering options for verifiable domain connections. *)

open Graphql_select

type t = Types.verifiable_domain_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order verifiable domains by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Verifiable_domain_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
