(** The input object [AgentAssignmentInput].

Represents configuration for assigning Copilot to an issue (public variant) *)

open Graphql_select

type t = Types.agent_assignment_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_target_repository_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [target_repository_id]: The Node ID of the target repository where Copilot should work. Defaults to the issue's repository if not provided.}
 {- [base_ref]: The base ref/branch for the repository. Defaults to the default branch if not provided.}
 {- [custom_instructions]: Custom instructions for Copilot.}
 {- [custom_agent]: Custom agent for Copilot.}} *)
let make ?target_repository_id ?base_ref ?custom_instructions ?custom_agent () :
    t =
  Input.make
    [
      Input.opt "targetRepositoryId" Id.jsont target_repository_id;
      Input.opt "baseRef" Jsont.string base_ref;
      Input.opt "customInstructions" Jsont.string custom_instructions;
      Input.opt "customAgent" Jsont.string custom_agent;
    ]

(** [clear_target_repository_id t] is [t] with the field [targetRepositoryId] set to [null], whatever [make] gave it. This is not the same as leaving [~target_repository_id] out of [make]: see {!make}. *)
let clear_target_repository_id (t : t) : t = Input.clear "targetRepositoryId" t

(** [clear_base_ref t] is [t] with the field [baseRef] set to [null], whatever [make] gave it. This is not the same as leaving [~base_ref] out of [make]: see {!make}. *)
let clear_base_ref (t : t) : t = Input.clear "baseRef" t

(** [clear_custom_instructions t] is [t] with the field [customInstructions] set to [null], whatever [make] gave it. This is not the same as leaving [~custom_instructions] out of [make]: see {!make}. *)
let clear_custom_instructions (t : t) : t = Input.clear "customInstructions" t

(** [clear_custom_agent t] is [t] with the field [customAgent] set to [null], whatever [make] gave it. This is not the same as leaving [~custom_agent] out of [make]: see {!make}. *)
let clear_custom_agent (t : t) : t = Input.clear "customAgent" t
