(** The input object [ProjectV2FieldValue].

The values that can be used to update a field of an item inside a Project. Only 1 value can be updated at a time. *)

open Graphql_select

type t = Types.project_v2_field_value

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_text]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_text t] is [t] with the field [text] set to [null], whatever [make] gave it. This is not the same as leaving [~text] out of [make]: see {!make}. *)
let clear_text (t : t) : t = Input.clear "text" t

(** [clear_number t] is [t] with the field [number] set to [null], whatever [make] gave it. This is not the same as leaving [~number] out of [make]: see {!make}. *)
let clear_number (t : t) : t = Input.clear "number" t

(** [clear_date t] is [t] with the field [date] set to [null], whatever [make] gave it. This is not the same as leaving [~date] out of [make]: see {!make}. *)
let clear_date (t : t) : t = Input.clear "date" t

(** [clear_single_select_option_id t] is [t] with the field [singleSelectOptionId] set to [null], whatever [make] gave it. This is not the same as leaving [~single_select_option_id] out of [make]: see {!make}. *)
let clear_single_select_option_id (t : t) : t =
  Input.clear "singleSelectOptionId" t

(** [clear_multi_select_option_ids t] is [t] with the field [multiSelectOptionIds] set to [null], whatever [make] gave it. This is not the same as leaving [~multi_select_option_ids] out of [make]: see {!make}. *)
let clear_multi_select_option_ids (t : t) : t =
  Input.clear "multiSelectOptionIds" t

(** [clear_iteration_id t] is [t] with the field [iterationId] set to [null], whatever [make] gave it. This is not the same as leaving [~iteration_id] out of [make]: see {!make}. *)
let clear_iteration_id (t : t) : t = Input.clear "iterationId" t
