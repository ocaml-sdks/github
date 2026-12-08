(** The input object [LabelUpdateInput].

Specifies a Label to set on an issue, with optional metadata such as a rationale. *)

open Graphql_select

type t = Types.label_update_input

(** [make ()] is the input object with the fields given.

{ul
 {- [rationale]: Optional rationale describing why this value was selected. Max 280 characters.}
 {- [suggest]: If true, the value is stored as a pending suggestion for human review rather than being applied directly.}
 {- [confidence]: The confidence level the agent had when selecting this value.}
 {- [label_id]: The ID of the Label.}} *)
let make ?rationale ?suggest ?confidence ~label_id () : t =
  Input.make
    [
      Input.opt "rationale" Jsont.string rationale;
      Input.opt "suggest" Jsont.bool suggest;
      Input.opt "confidence" Issue_event_confidence_level.jsont confidence;
      Input.field "labelId" Id.jsont label_id;
    ]

(** [clear_rationale t] is [t] with [rationale] set to [null]. *)
let clear_rationale (t : t) : t = Input.clear "rationale" t

(** [clear_suggest t] is [t] with [suggest] set to [null]. *)
let clear_suggest (t : t) : t = Input.clear "suggest" t

(** [clear_confidence t] is [t] with [confidence] set to [null]. *)
let clear_confidence (t : t) : t = Input.clear "confidence" t
