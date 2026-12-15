(** The input object [PackageVersionOrder].

Ways in which lists of package versions can be ordered upon return. *)

open Graphql_select

type t = Types.package_version_order

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_field]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [field]: The field in which to order package versions by.}
 {- [direction]: The direction in which to order package versions by the specified field.}} *)
let make ?field ?direction () : t =
  Input.make
    [
      Input.opt "field" Package_version_order_field.jsont field;
      Input.opt "direction" Order_direction.jsont direction;
    ]

(** [clear_field t] is [t] with the field [field] set to [null], whatever [make] gave it. This is not the same as leaving [~field] out of [make]: see {!make}. *)
let clear_field (t : t) : t = Input.clear "field" t

(** [clear_direction t] is [t] with the field [direction] set to [null], whatever [make] gave it. This is not the same as leaving [~direction] out of [make]: see {!make}. *)
let clear_direction (t : t) : t = Input.clear "direction" t
