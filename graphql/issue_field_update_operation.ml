(** The enum [IssueFieldUpdateOperation].

The operation to perform on an issue field value.

{ul
 {- [`SET]: Replaces the field value.}
 {- [`ADD]: Sets a scalar field or adds options to a multi-select field.}
 {- [`REMOVE]: Removes options from a multi-select field.}
 {- [`CLEAR]: Clears the field value.}} *)

type t = Types.issue_field_update_operation

let to_string : t -> string = function
  | `SET -> "SET"
  | `ADD -> "ADD"
  | `REMOVE -> "REMOVE"
  | `CLEAR -> "CLEAR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SET" -> `SET
  | "ADD" -> `ADD
  | "REMOVE" -> `REMOVE
  | "CLEAR" -> `CLEAR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueFieldUpdateOperation" ~dec:of_string ~enc:to_string
         Jsont.string))
