(** The enum [IssueFieldOrderField].

Properties by which issue field connections can be ordered.

{ul
 {- [`CREATED_AT]: Order issue fields by creation time}
 {- [`NAME]: Order issue fields by name}} *)

type t = Types.issue_field_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `NAME -> "NAME"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "NAME" -> `NAME
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueFieldOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
