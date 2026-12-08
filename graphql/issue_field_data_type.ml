(** The enum [IssueFieldDataType].

The type of an issue field.

{ul
 {- [`TEXT]: Text}
 {- [`SINGLE_SELECT]: Single Select}
 {- [`DATE]: Date}
 {- [`NUMBER]: Number}
 {- [`MULTI_SELECT]: Multi Select}} *)

type t = Types.issue_field_data_type

let to_string : t -> string = function
  | `TEXT -> "TEXT"
  | `SINGLE_SELECT -> "SINGLE_SELECT"
  | `DATE -> "DATE"
  | `NUMBER -> "NUMBER"
  | `MULTI_SELECT -> "MULTI_SELECT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TEXT" -> `TEXT
  | "SINGLE_SELECT" -> `SINGLE_SELECT
  | "DATE" -> `DATE
  | "NUMBER" -> `NUMBER
  | "MULTI_SELECT" -> `MULTI_SELECT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueFieldDataType" ~dec:of_string ~enc:to_string
         Jsont.string))
