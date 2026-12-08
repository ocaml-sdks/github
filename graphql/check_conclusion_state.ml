(** The enum [CheckConclusionState].

The possible states for a check suite or run conclusion.

{ul
 {- [`ACTION_REQUIRED]: The check suite or run requires action.}
 {- [`TIMED_OUT]: The check suite or run has timed out.}
 {- [`CANCELLED]: The check suite or run has been cancelled.}
 {- [`FAILURE]: The check suite or run has failed.}
 {- [`SUCCESS]: The check suite or run has succeeded.}
 {- [`NEUTRAL]: The check suite or run was neutral.}
 {- [`SKIPPED]: The check suite or run was skipped.}
 {- [`STARTUP_FAILURE]: The check suite or run has failed at startup.}
 {- [`STALE]: The check suite or run was marked stale by GitHub. Only GitHub can use this conclusion.}} *)

type t = Types.check_conclusion_state

let to_string : t -> string = function
  | `ACTION_REQUIRED -> "ACTION_REQUIRED"
  | `TIMED_OUT -> "TIMED_OUT"
  | `CANCELLED -> "CANCELLED"
  | `FAILURE -> "FAILURE"
  | `SUCCESS -> "SUCCESS"
  | `NEUTRAL -> "NEUTRAL"
  | `SKIPPED -> "SKIPPED"
  | `STARTUP_FAILURE -> "STARTUP_FAILURE"
  | `STALE -> "STALE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACTION_REQUIRED" -> `ACTION_REQUIRED
  | "TIMED_OUT" -> `TIMED_OUT
  | "CANCELLED" -> `CANCELLED
  | "FAILURE" -> `FAILURE
  | "SUCCESS" -> `SUCCESS
  | "NEUTRAL" -> `NEUTRAL
  | "SKIPPED" -> `SKIPPED
  | "STARTUP_FAILURE" -> `STARTUP_FAILURE
  | "STALE" -> `STALE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CheckConclusionState" ~dec:of_string ~enc:to_string
         Jsont.string))
