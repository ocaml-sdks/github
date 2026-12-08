(** The enum [ProjectV2ViewOrderField].

Properties by which project v2 view connections can be ordered.

{ul
 {- [`POSITION]: Order project v2 views by position}
 {- [`CREATED_AT]: Order project v2 views by creation time}
 {- [`NAME]: Order project v2 views by name}} *)

type t = Types.project_v2_view_order_field

let to_string : t -> string = function
  | `POSITION -> "POSITION"
  | `CREATED_AT -> "CREATED_AT"
  | `NAME -> "NAME"
  | `Unknown s -> s

let of_string : string -> t = function
  | "POSITION" -> `POSITION
  | "CREATED_AT" -> `CREATED_AT
  | "NAME" -> `NAME
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2ViewOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
