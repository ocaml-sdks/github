(** The input object [SecurityAdvisoryOrder].

Ordering options for security advisory connections *)

open Graphql_select

type t = Types.security_advisory_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order security advisories by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Security_advisory_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
