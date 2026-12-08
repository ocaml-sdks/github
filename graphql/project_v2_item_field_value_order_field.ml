(** The enum [ProjectV2ItemFieldValueOrderField].

Properties by which project v2 item field value connections can be ordered.

{ul
 {- [`POSITION]: Order project v2 item field values by the their position in the project}} *)

type t = Types.project_v2_item_field_value_order_field

let to_string : t -> string = function
  | `POSITION -> "POSITION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "POSITION" -> `POSITION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2ItemFieldValueOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
