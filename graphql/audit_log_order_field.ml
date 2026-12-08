(** The enum [AuditLogOrderField].

Properties by which Audit Log connections can be ordered.

{ul
 {- [`CREATED_AT]: Order audit log entries by timestamp}} *)

type t = Types.audit_log_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"AuditLogOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
