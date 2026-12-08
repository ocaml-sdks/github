(** The input object [IssueFieldSingleSelectOptionInput].

A single selection option for an issue field. *)

open Graphql_select

type t = Types.issue_field_single_select_option_input

(** [make ()] is the input object with the fields given.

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

(** [clear_description t] is [t] with [description] set to [null]. *)
let clear_description (t : t) : t = Input.clear "description" t
