(** The enum [ProjectV2StatusUpdateOrderField].

Properties by which project v2 status updates can be ordered.

{ul
 {- [`CREATED_AT]: Allows chronological ordering of project v2 status updates.}} *)

type t = Types.project_v2_status_update_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2StatusUpdateOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
