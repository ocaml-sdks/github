(** The input object [IssueFieldSingleSelectOptionInput].

A single selection option for an issue field. *)

open Graphql_select

type t = Types.issue_field_single_select_option_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~name ~color ~priority () |> clear_description]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [name]: The name of the option.}
 {- [color]: The color associated with the option.}
 {- [description]: A description of the option.}
 {- [priority]: The priority of the option in the list.}} *)
let make ~name ~color ?description ~priority () : t =
  Input.make
    [
      Input.field "name" Jsont.string name;
      Input.field "color" Issue_field_single_select_option_color.jsont color;
      Input.opt "description" Jsont.string description;
      Input.field "priority" Scalar.small_int priority;
    ]

(** [clear_description t] is [t] with the field [description] set to [null], whatever [make] gave it. This is not the same as leaving [~description] out of [make]: see {!make}. *)
let clear_description (t : t) : t = Input.clear "description" t
