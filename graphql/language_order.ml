(** The input object [LanguageOrder].

Ordering options for language connections. *)

open Graphql_select

type t = Types.language_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order languages by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Language_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
