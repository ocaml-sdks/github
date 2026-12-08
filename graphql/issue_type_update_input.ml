(** The input object [IssueTypeUpdateInput].

Specifies an Issue Type to set on an issue, with optional metadata such as a rationale. *)

open Graphql_select

type t = Types.issue_type_update_input

(** [make ()] is the input object with the fields given.

{ul
 {- [rationale]: Optional rationale describing why this value was selected. Max 280 characters.}
 {- [suggest]: If true, the value is stored as a pending suggestion for human review rather than being applied directly.}
 {- [confidence]: The confidence level the agent had when selecting this value.}
 {- [issue_type_id]: The ID of the Issue Type to set on this issue. Pass null to clear the issue type.}} *)
let make ?rationale ?suggest ?confidence ?issue_type_id () : t =
  Input.make
    [
      Input.opt "rationale" Jsont.string rationale;
      Input.opt "suggest" Jsont.bool suggest;
      Input.opt "confidence" Issue_event_confidence_level.jsont confidence;
      Input.opt "issueTypeId" Id.jsont issue_type_id;
    ]

(** [clear_rationale t] is [t] with [rationale] set to [null]. *)
let clear_rationale (t : t) : t = Input.clear "rationale" t

(** [clear_suggest t] is [t] with [suggest] set to [null]. *)
let clear_suggest (t : t) : t = Input.clear "suggest" t

(** [clear_confidence t] is [t] with [confidence] set to [null]. *)
let clear_confidence (t : t) : t = Input.clear "confidence" t

(** [clear_issue_type_id t] is [t] with [issueTypeId] set to [null]. *)
let clear_issue_type_id (t : t) : t = Input.clear "issueTypeId" t
