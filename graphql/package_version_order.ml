(** The input object [PackageVersionOrder].

Ways in which lists of package versions can be ordered upon return. *)

open Graphql_select

type t = Types.package_version_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field in which to order package versions by.}
 {- [direction]: The direction in which to order package versions by the specified field.}} *)
let make ?field ?direction () : t =
  Input.make
    [
      Input.opt "field" Package_version_order_field.jsont field;
      Input.opt "direction" Order_direction.jsont direction;
    ]

(** [clear_field t] is [t] with [field] set to [null]. *)
let clear_field (t : t) : t = Input.clear "field" t

(** [clear_direction t] is [t] with [direction] set to [null]. *)
let clear_direction (t : t) : t = Input.clear "direction" t
