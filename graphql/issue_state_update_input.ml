(** The input object [IssueStateUpdateInput].

Specifies a target state for an issue, with optional metadata such as a rationale, close reason, or duplicate reference. Suggestion metadata ([rationale], [confidence], [suggest]) is only meaningful when [value] is [CLOSED]; it is silently ignored otherwise. *)

open Graphql_select

type t = Types.issue_state_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~value () |> clear_state_reason]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [value]: The target state.}
 {- [state_reason]: The reason for closing the issue. Only meaningful when [value] is [CLOSED].}
 {- [duplicate_issue_id]: The ID of the issue that this is a duplicate of. Only meaningful when [value] is [CLOSED] and [stateReason] is [DUPLICATE].}
 {- [rationale]: Optional rationale describing why the issue is being closed. Only meaningful when [value] is [CLOSED]. Max 280 characters.}
 {- [suggest]: If true, the close is stored as a pending suggestion for human review rather than being applied directly. Only meaningful when [value] is [CLOSED]; silently ignored otherwise.}
 {- [confidence]: The confidence level the agent had when suggesting this close. Only meaningful when [value] is [CLOSED].}} *)
let make ~value ?state_reason ?duplicate_issue_id ?rationale ?suggest
    ?confidence () : t =
  Input.make
    [
      Input.field "value" Issue_state.jsont value;
      Input.opt "stateReason" Issue_closed_state_reason.jsont state_reason;
      Input.opt "duplicateIssueId" Id.jsont duplicate_issue_id;
      Input.opt "rationale" Jsont.string rationale;
      Input.opt "suggest" Jsont.bool suggest;
      Input.opt "confidence" Issue_event_confidence_level.jsont confidence;
    ]

(** [clear_state_reason t] is [t] with the field [stateReason] set to [null], whatever [make] gave it. This is not the same as leaving [~state_reason] out of [make]: see {!make}. *)
let clear_state_reason (t : t) : t = Input.clear "stateReason" t

(** [clear_duplicate_issue_id t] is [t] with the field [duplicateIssueId] set to [null], whatever [make] gave it. This is not the same as leaving [~duplicate_issue_id] out of [make]: see {!make}. *)
let clear_duplicate_issue_id (t : t) : t = Input.clear "duplicateIssueId" t

(** [clear_rationale t] is [t] with the field [rationale] set to [null], whatever [make] gave it. This is not the same as leaving [~rationale] out of [make]: see {!make}. *)
let clear_rationale (t : t) : t = Input.clear "rationale" t

(** [clear_suggest t] is [t] with the field [suggest] set to [null], whatever [make] gave it. This is not the same as leaving [~suggest] out of [make]: see {!make}. *)
let clear_suggest (t : t) : t = Input.clear "suggest" t

(** [clear_confidence t] is [t] with the field [confidence] set to [null], whatever [make] gave it. This is not the same as leaving [~confidence] out of [make]: see {!make}. *)
let clear_confidence (t : t) : t = Input.clear "confidence" t
