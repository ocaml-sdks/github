(** The enum [ProjectV2CustomFieldType].

The type of a project field.

{ul
 {- [`TEXT]: Text}
 {- [`SINGLE_SELECT]: Single Select}
 {- [`MULTI_SELECT]: Multi Select}
 {- [`NUMBER]: Number}
 {- [`DATE]: Date}
 {- [`ITERATION]: Iteration}} *)

type t = Types.project_v2_custom_field_type

let to_string : t -> string = function
  | `TEXT -> "TEXT"
  | `SINGLE_SELECT -> "SINGLE_SELECT"
  | `MULTI_SELECT -> "MULTI_SELECT"
  | `NUMBER -> "NUMBER"
  | `DATE -> "DATE"
  | `ITERATION -> "ITERATION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TEXT" -> `TEXT
  | "SINGLE_SELECT" -> `SINGLE_SELECT
  | "MULTI_SELECT" -> `MULTI_SELECT
  | "NUMBER" -> `NUMBER
  | "DATE" -> `DATE
  | "ITERATION" -> `ITERATION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2CustomFieldType" ~dec:of_string ~enc:to_string
         Jsont.string))
