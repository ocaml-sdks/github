(** The input object [GistOrder].

Ordering options for gist connections *)

open Graphql_select

type t = Types.gist_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order repositories by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Gist_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
