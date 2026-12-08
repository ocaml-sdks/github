(** The enum [WorkflowState].

The possible states for a workflow.

{ul
 {- [`ACTIVE]: The workflow is active.}
 {- [`DELETED]: The workflow was deleted from the git repository.}
 {- [`DISABLED_FORK]: The workflow was disabled by default on a fork.}
 {- [`DISABLED_INACTIVITY]: The workflow was disabled for inactivity in the repository.}
 {- [`DISABLED_MANUALLY]: The workflow was disabled manually.}} *)

type t = Types.workflow_state

let to_string : t -> string = function
  | `ACTIVE -> "ACTIVE"
  | `DELETED -> "DELETED"
  | `DISABLED_FORK -> "DISABLED_FORK"
  | `DISABLED_INACTIVITY -> "DISABLED_INACTIVITY"
  | `DISABLED_MANUALLY -> "DISABLED_MANUALLY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACTIVE" -> `ACTIVE
  | "DELETED" -> `DELETED
  | "DISABLED_FORK" -> `DISABLED_FORK
  | "DISABLED_INACTIVITY" -> `DISABLED_INACTIVITY
  | "DISABLED_MANUALLY" -> `DISABLED_MANUALLY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"WorkflowState" ~dec:of_string ~enc:to_string
         Jsont.string))
