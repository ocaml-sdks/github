(** The input object [ProjectV2SingleSelectFieldOptionInput].

Represents a single select field option *)

open Graphql_select

type t = Types.project_v2_single_select_field_option_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of an existing single select option. Include this to preserve the option's identity during updates, preventing item field values from being cleared.}
 {- [name]: The name of the option}
 {- [color]: The display color of the option}
 {- [description]: The description text of the option}} *)
let make ?id ~name ~color ~description () : t =
  Input.make
    [
      Input.opt "id" Jsont.string id;
      Input.field "name" Jsont.string name;
      Input.field "color" Project_v2_single_select_field_option_color.jsont
        color;
      Input.field "description" Jsont.string description;
    ]

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t
