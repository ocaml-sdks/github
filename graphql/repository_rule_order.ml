(** The input object [RepositoryRuleOrder].

Ordering options for repository rules. *)

open Graphql_select

type t = Types.repository_rule_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order repository rules by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Repository_rule_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
