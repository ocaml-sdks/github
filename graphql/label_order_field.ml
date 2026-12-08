(** The enum [LabelOrderField].

Properties by which label connections can be ordered.

{ul
 {- [`NAME]: Order labels by name}
 {- [`CREATED_AT]: Order labels by creation time}
 {- [`ISSUE_COUNT]: Order labels by issue count}} *)

type t = Types.label_order_field

let to_string : t -> string = function
  | `NAME -> "NAME"
  | `CREATED_AT -> "CREATED_AT"
  | `ISSUE_COUNT -> "ISSUE_COUNT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NAME" -> `NAME
  | "CREATED_AT" -> `CREATED_AT
  | "ISSUE_COUNT" -> `ISSUE_COUNT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"LabelOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
