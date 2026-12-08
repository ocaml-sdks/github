(** The enum [CustomPropertyValueType].

The allowed value types for a custom property definition.

{ul
 {- [`STRING]: A string value.}
 {- [`MULTI_SELECT]: A multi-select value.}
 {- [`SINGLE_SELECT]: A single-select value.}
 {- [`TRUE_FALSE]: A true/false value.}
 {- [`URL]: A URL value.}} *)

type t = Types.custom_property_value_type

let to_string : t -> string = function
  | `STRING -> "STRING"
  | `MULTI_SELECT -> "MULTI_SELECT"
  | `SINGLE_SELECT -> "SINGLE_SELECT"
  | `TRUE_FALSE -> "TRUE_FALSE"
  | `URL -> "URL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "STRING" -> `STRING
  | "MULTI_SELECT" -> `MULTI_SELECT
  | "SINGLE_SELECT" -> `SINGLE_SELECT
  | "TRUE_FALSE" -> `TRUE_FALSE
  | "URL" -> `URL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomPropertyValueType" ~dec:of_string ~enc:to_string
         Jsont.string))
