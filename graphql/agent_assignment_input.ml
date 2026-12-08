(** The input object [AgentAssignmentInput].

Represents configuration for assigning Copilot to an issue (public variant) *)

open Graphql_select

type t = Types.agent_assignment_input

(** [make ()] is the input object with the fields given.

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

(** [clear_target_repository_id t] is [t] with [targetRepositoryId] set to [null]. *)
let clear_target_repository_id (t : t) : t = Input.clear "targetRepositoryId" t

(** [clear_base_ref t] is [t] with [baseRef] set to [null]. *)
let clear_base_ref (t : t) : t = Input.clear "baseRef" t

(** [clear_custom_instructions t] is [t] with [customInstructions] set to [null]. *)
let clear_custom_instructions (t : t) : t = Input.clear "customInstructions" t

(** [clear_custom_agent t] is [t] with [customAgent] set to [null]. *)
let clear_custom_agent (t : t) : t = Input.clear "customAgent" t
