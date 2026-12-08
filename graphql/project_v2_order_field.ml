(** The enum [ProjectV2OrderField].

Properties by which projects can be ordered.

{ul
 {- [`TITLE]: The project's title}
 {- [`NUMBER]: The project's number}
 {- [`UPDATED_AT]: The project's date and time of update}
 {- [`CREATED_AT]: The project's date and time of creation}} *)

type t = Types.project_v2_order_field

let to_string : t -> string = function
  | `TITLE -> "TITLE"
  | `NUMBER -> "NUMBER"
  | `UPDATED_AT -> "UPDATED_AT"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TITLE" -> `TITLE
  | "NUMBER" -> `NUMBER
  | "UPDATED_AT" -> `UPDATED_AT
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2OrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
