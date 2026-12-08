(** The input object [ProjectV2FieldValue].

The values that can be used to update a field of an item inside a Project. Only 1 value can be updated at a time. *)

open Graphql_select

type t = Types.project_v2_field_value

(** [make ()] is the input object with the fields given.

{ul
 {- [text]: The text to set on the field.}
 {- [number]: The number to set on the field.}
 {- [date]: The ISO 8601 date to set on the field.}
 {- [single_select_option_id]: The id of the single select option to set on the field.}
 {- [multi_select_option_ids]: The ids of the multi select options to set on the field.}
 {- [iteration_id]: The id of the iteration to set on the field.}} *)
let make ?text ?number ?date ?single_select_option_id ?multi_select_option_ids
    ?iteration_id () : t =
  Input.make
    [
      Input.opt "text" Jsont.string text;
      Input.opt "number" Jsont.number number;
      Input.opt "date" Scalar.date date;
      Input.opt "singleSelectOptionId" Jsont.string single_select_option_id;
      Input.opt "multiSelectOptionIds" (Jsont.list Jsont.string)
        multi_select_option_ids;
      Input.opt "iterationId" Jsont.string iteration_id;
    ]

(** [clear_text t] is [t] with [text] set to [null]. *)
let clear_text (t : t) : t = Input.clear "text" t

(** [clear_number t] is [t] with [number] set to [null]. *)
let clear_number (t : t) : t = Input.clear "number" t

(** [clear_date t] is [t] with [date] set to [null]. *)
let clear_date (t : t) : t = Input.clear "date" t

(** [clear_single_select_option_id t] is [t] with [singleSelectOptionId] set to [null]. *)
let clear_single_select_option_id (t : t) : t =
  Input.clear "singleSelectOptionId" t

(** [clear_multi_select_option_ids t] is [t] with [multiSelectOptionIds] set to [null]. *)
let clear_multi_select_option_ids (t : t) : t =
  Input.clear "multiSelectOptionIds" t

(** [clear_iteration_id t] is [t] with [iterationId] set to [null]. *)
let clear_iteration_id (t : t) : t = Input.clear "iterationId" t
