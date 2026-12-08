(** The enum [IssueTypeOrderField].

Properties by which issue type connections can be ordered.

{ul
 {- [`CREATED_AT]: Order issue types by creation time}
 {- [`NAME]: Order issue types by name}} *)

type t = Types.issue_type_order_field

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
      (Jsont.map ~kind:"IssueTypeOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
