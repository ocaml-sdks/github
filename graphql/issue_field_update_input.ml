(** The input object [IssueFieldUpdateInput].

Updates an issue field using its user-facing name. *)

open Graphql_select

type t = Types.issue_field_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~field_name ~operation () |> clear_value]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_value t] is [t] with the field [value] set to [null], whatever [make] gave it. This is not the same as leaving [~value] out of [make]: see {!make}. *)
let clear_value (t : t) : t = Input.clear "value" t
