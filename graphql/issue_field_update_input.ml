(** The input object [IssueFieldUpdateInput].

Updates an issue field using its user-facing name. *)

open Graphql_select

type t = Types.issue_field_update_input

(** [make ()] is the input object with the fields given.

{ul
 {- [field_name]: The name of the issue field.}
 {- [operation]: The operation to perform.}
 {- [value]: The value or comma-separated option names for the operation.}} *)
let make ~field_name ~operation ?value () : t =
  Input.make
    [
      Input.field "fieldName" Jsont.string field_name;
      Input.field "operation" Issue_field_update_operation.jsont operation;
      Input.opt "value" Jsont.string value;
    ]

(** [clear_value t] is [t] with [value] set to [null]. *)
let clear_value (t : t) : t = Input.clear "value" t
