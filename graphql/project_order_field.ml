(** The enum [ProjectOrderField].

Properties by which project connections can be ordered.

{ul
 {- [`CREATED_AT]: Order projects by creation time}
 {- [`UPDATED_AT]: Order projects by update time}
 {- [`NAME]: Order projects by name}} *)

type t = Types.project_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `UPDATED_AT -> "UPDATED_AT"
  | `NAME -> "NAME"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "UPDATED_AT" -> `UPDATED_AT
  | "NAME" -> `NAME
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
