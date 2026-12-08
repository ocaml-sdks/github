(** The input object [AuditLogOrder].

Ordering options for Audit Log connections. *)

open Graphql_select

type t = Types.audit_log_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order Audit Logs by.}
 {- [direction]: The ordering direction.}} *)
let make ?field ?direction () : t =
  Input.make
    [
      Input.opt "field" Audit_log_order_field.jsont field;
      Input.opt "direction" Order_direction.jsont direction;
    ]

(** [clear_field t] is [t] with [field] set to [null]. *)
let clear_field (t : t) : t = Input.clear "field" t

(** [clear_direction t] is [t] with [direction] set to [null]. *)
let clear_direction (t : t) : t = Input.clear "direction" t
