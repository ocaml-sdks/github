(** The enum [CheckRunState].

The possible states of a check run in a status rollup.

{ul
 {- [`ACTION_REQUIRED]: The check run requires action.}
 {- [`CANCELLED]: The check run has been cancelled.}
 {- [`COMPLETED]: The check run has been completed.}
 {- [`FAILURE]: The check run has failed.}
 {- [`IN_PROGRESS]: The check run is in progress.}
 {- [`NEUTRAL]: The check run was neutral.}
 {- [`PENDING]: The check run is in pending state.}
 {- [`QUEUED]: The check run has been queued.}
 {- [`SKIPPED]: The check run was skipped.}
 {- [`STALE]: The check run was marked stale by GitHub. Only GitHub can use this conclusion.}
 {- [`STARTUP_FAILURE]: The check run has failed at startup.}
 {- [`SUCCESS]: The check run has succeeded.}
 {- [`TIMED_OUT]: The check run has timed out.}
 {- [`WAITING]: The check run is in waiting state.}} *)

type t = Types.check_run_state

let to_string : t -> string = function
  | `ACTION_REQUIRED -> "ACTION_REQUIRED"
  | `CANCELLED -> "CANCELLED"
  | `COMPLETED -> "COMPLETED"
  | `FAILURE -> "FAILURE"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `NEUTRAL -> "NEUTRAL"
  | `PENDING -> "PENDING"
  | `QUEUED -> "QUEUED"
  | `SKIPPED -> "SKIPPED"
  | `STALE -> "STALE"
  | `STARTUP_FAILURE -> "STARTUP_FAILURE"
  | `SUCCESS -> "SUCCESS"
  | `TIMED_OUT -> "TIMED_OUT"
  | `WAITING -> "WAITING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACTION_REQUIRED" -> `ACTION_REQUIRED
  | "CANCELLED" -> `CANCELLED
  | "COMPLETED" -> `COMPLETED
  | "FAILURE" -> `FAILURE
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "NEUTRAL" -> `NEUTRAL
  | "PENDING" -> `PENDING
  | "QUEUED" -> `QUEUED
  | "SKIPPED" -> `SKIPPED
  | "STALE" -> `STALE
  | "STARTUP_FAILURE" -> `STARTUP_FAILURE
  | "SUCCESS" -> `SUCCESS
  | "TIMED_OUT" -> `TIMED_OUT
  | "WAITING" -> `WAITING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CheckRunState" ~dec:of_string ~enc:to_string
         Jsont.string))
