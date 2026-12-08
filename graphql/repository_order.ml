(** The input object [RepositoryOrder].

Ordering options for repository connections *)

open Graphql_select

type t = Types.repository_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order repositories by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Repository_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
