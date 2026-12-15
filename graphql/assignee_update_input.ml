(** The input object [AssigneeUpdateInput].

Specifies an actor (user or bot) to assign to an issue, with optional metadata such as a rationale. *)

open Graphql_select

type t = Types.assignee_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~actor_id () |> clear_rationale]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [rationale]: Optional rationale describing why this value was selected. Max 280 characters.}
 {- [suggest]: If true, the value is stored as a pending suggestion for human review rather than being applied directly.}
 {- [confidence]: The confidence level the agent had when selecting this value.}
 {- [actor_id]: The ID of the actor (user or bot) to assign.}} *)
let make ?rationale ?suggest ?confidence ~actor_id () : t =
  Input.make
    [
      Input.opt "rationale" Jsont.string rationale;
      Input.opt "suggest" Jsont.bool suggest;
      Input.opt "confidence" Issue_event_confidence_level.jsont confidence;
      Input.field "actorId" Id.jsont actor_id;
    ]

(** [clear_rationale t] is [t] with the field [rationale] set to [null], whatever [make] gave it. This is not the same as leaving [~rationale] out of [make]: see {!make}. *)
let clear_rationale (t : t) : t = Input.clear "rationale" t

(** [clear_suggest t] is [t] with the field [suggest] set to [null], whatever [make] gave it. This is not the same as leaving [~suggest] out of [make]: see {!make}. *)
let clear_suggest (t : t) : t = Input.clear "suggest" t

(** [clear_confidence t] is [t] with the field [confidence] set to [null], whatever [make] gave it. This is not the same as leaving [~confidence] out of [make]: see {!make}. *)
let clear_confidence (t : t) : t = Input.clear "confidence" t
