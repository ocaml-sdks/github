(** The input object [IssueFieldValueFilter].

A filter for matching an issue field value. Exactly one value argument should be provided. *)

open Graphql_select

type t = Types.issue_field_value_filter

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_field_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [field_id]: The ID of the issue field to filter by. Exactly one of [fieldId] or [fieldName] must be provided.}
 {- [field_name]: The name of the issue field to filter by. Exactly one of [fieldId] or [fieldName] must be provided.}
 {- [text_value]: Matches a text issue field value.}
 {- [date_value]: Matches a date issue field value (YYYY-MM-DD).}
 {- [number_value]: Matches a numeric issue field value.}
 {- [single_select_option_id]: Matches a single-select issue field option by ID.}
 {- [single_select_option_value]: Matches a single-select issue field option by name.}
 {- [multi_select_option_ids]: Matches issues containing all of the multi-select issue field option IDs.}
 {- [multi_select_option_values]: Matches issues containing all of the multi-select issue field option names.}} *)
let make ?field_id ?field_name ?text_value ?date_value ?number_value
    ?single_select_option_id ?single_select_option_value
    ?multi_select_option_ids ?multi_select_option_values () : t =
  Input.make
    [
      Input.opt "fieldId" Id.jsont field_id;
      Input.opt "fieldName" Jsont.string field_name;
      Input.opt "textValue" Jsont.string text_value;
      Input.opt "dateValue" Jsont.string date_value;
      Input.opt "numberValue" Jsont.number number_value;
      Input.opt "singleSelectOptionId" Id.jsont single_select_option_id;
      Input.opt "singleSelectOptionValue" Jsont.string
        single_select_option_value;
      Input.opt "multiSelectOptionIds" (Jsont.list Id.jsont)
        multi_select_option_ids;
      Input.opt "multiSelectOptionValues" (Jsont.list Jsont.string)
        multi_select_option_values;
    ]

(** [clear_field_id t] is [t] with the field [fieldId] set to [null], whatever [make] gave it. This is not the same as leaving [~field_id] out of [make]: see {!make}. *)
let clear_field_id (t : t) : t = Input.clear "fieldId" t

(** [clear_field_name t] is [t] with the field [fieldName] set to [null], whatever [make] gave it. This is not the same as leaving [~field_name] out of [make]: see {!make}. *)
let clear_field_name (t : t) : t = Input.clear "fieldName" t

(** [clear_text_value t] is [t] with the field [textValue] set to [null], whatever [make] gave it. This is not the same as leaving [~text_value] out of [make]: see {!make}. *)
let clear_text_value (t : t) : t = Input.clear "textValue" t

(** [clear_date_value t] is [t] with the field [dateValue] set to [null], whatever [make] gave it. This is not the same as leaving [~date_value] out of [make]: see {!make}. *)
let clear_date_value (t : t) : t = Input.clear "dateValue" t

(** [clear_number_value t] is [t] with the field [numberValue] set to [null], whatever [make] gave it. This is not the same as leaving [~number_value] out of [make]: see {!make}. *)
let clear_number_value (t : t) : t = Input.clear "numberValue" t

(** [clear_single_select_option_id t] is [t] with the field [singleSelectOptionId] set to [null], whatever [make] gave it. This is not the same as leaving [~single_select_option_id] out of [make]: see {!make}. *)
let clear_single_select_option_id (t : t) : t =
  Input.clear "singleSelectOptionId" t

(** [clear_single_select_option_value t] is [t] with the field [singleSelectOptionValue] set to [null], whatever [make] gave it. This is not the same as leaving [~single_select_option_value] out of [make]: see {!make}. *)
let clear_single_select_option_value (t : t) : t =
  Input.clear "singleSelectOptionValue" t

(** [clear_multi_select_option_ids t] is [t] with the field [multiSelectOptionIds] set to [null], whatever [make] gave it. This is not the same as leaving [~multi_select_option_ids] out of [make]: see {!make}. *)
let clear_multi_select_option_ids (t : t) : t =
  Input.clear "multiSelectOptionIds" t

(** [clear_multi_select_option_values t] is [t] with the field [multiSelectOptionValues] set to [null], whatever [make] gave it. This is not the same as leaving [~multi_select_option_values] out of [make]: see {!make}. *)
let clear_multi_select_option_values (t : t) : t =
  Input.clear "multiSelectOptionValues" t
