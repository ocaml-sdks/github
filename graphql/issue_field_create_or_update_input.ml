(** The input object [IssueFieldCreateOrUpdateInput].

Represents an issue field value that must be set on an issue during issue creation *)

open Graphql_select

type t = Types.issue_field_create_or_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~field_id () |> clear_rationale]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [rationale]: Optional rationale describing why this value was selected. Max 280 characters.}
 {- [suggest]: If true, the value is stored as a pending suggestion for human review rather than being applied directly.}
 {- [confidence]: The confidence level the agent had when selecting this value.}
 {- [field_id]: The ID of the issue field}
 {- [text_value]: The text value, for a text field}
 {- [date_value]: The date value, for a date field}
 {- [single_select_option_id]: The ID of the selected option, for a single select field}
 {- [multi_select_option_ids]: The IDs of the selected options, for a multi select field}
 {- [number_value]: The numeric value, for a number field}
 {- [delete]: Set to true to delete the field value}} *)
let make ?rationale ?suggest ?confidence ~field_id ?text_value ?date_value
    ?single_select_option_id ?multi_select_option_ids ?number_value ?delete () :
    t =
  Input.make
    [
      Input.opt "rationale" Jsont.string rationale;
      Input.opt "suggest" Jsont.bool suggest;
      Input.opt "confidence" Issue_event_confidence_level.jsont confidence;
      Input.field "fieldId" Id.jsont field_id;
      Input.opt "textValue" Jsont.string text_value;
      Input.opt "dateValue" Jsont.string date_value;
      Input.opt "singleSelectOptionId" Id.jsont single_select_option_id;
      Input.opt "multiSelectOptionIds" (Jsont.list Id.jsont)
        multi_select_option_ids;
      Input.opt "numberValue" Jsont.number number_value;
      Input.opt "delete" Jsont.bool delete;
    ]

(** [clear_rationale t] is [t] with the field [rationale] set to [null], whatever [make] gave it. This is not the same as leaving [~rationale] out of [make]: see {!make}. *)
let clear_rationale (t : t) : t = Input.clear "rationale" t

(** [clear_suggest t] is [t] with the field [suggest] set to [null], whatever [make] gave it. This is not the same as leaving [~suggest] out of [make]: see {!make}. *)
let clear_suggest (t : t) : t = Input.clear "suggest" t

(** [clear_confidence t] is [t] with the field [confidence] set to [null], whatever [make] gave it. This is not the same as leaving [~confidence] out of [make]: see {!make}. *)
let clear_confidence (t : t) : t = Input.clear "confidence" t

(** [clear_text_value t] is [t] with the field [textValue] set to [null], whatever [make] gave it. This is not the same as leaving [~text_value] out of [make]: see {!make}. *)
let clear_text_value (t : t) : t = Input.clear "textValue" t

(** [clear_date_value t] is [t] with the field [dateValue] set to [null], whatever [make] gave it. This is not the same as leaving [~date_value] out of [make]: see {!make}. *)
let clear_date_value (t : t) : t = Input.clear "dateValue" t

(** [clear_single_select_option_id t] is [t] with the field [singleSelectOptionId] set to [null], whatever [make] gave it. This is not the same as leaving [~single_select_option_id] out of [make]: see {!make}. *)
let clear_single_select_option_id (t : t) : t =
  Input.clear "singleSelectOptionId" t

(** [clear_multi_select_option_ids t] is [t] with the field [multiSelectOptionIds] set to [null], whatever [make] gave it. This is not the same as leaving [~multi_select_option_ids] out of [make]: see {!make}. *)
let clear_multi_select_option_ids (t : t) : t =
  Input.clear "multiSelectOptionIds" t

(** [clear_number_value t] is [t] with the field [numberValue] set to [null], whatever [make] gave it. This is not the same as leaving [~number_value] out of [make]: see {!make}. *)
let clear_number_value (t : t) : t = Input.clear "numberValue" t

(** [clear_delete t] is [t] with the field [delete] set to [null], whatever [make] gave it. This is not the same as leaving [~delete] out of [make]: see {!make}. *)
let clear_delete (t : t) : t = Input.clear "delete" t
