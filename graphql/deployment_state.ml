(** The enum [DeploymentState].

The possible states in which a deployment can be.

{ul
 {- [`ABANDONED]: The pending deployment was not updated after 30 minutes.}
 {- [`ACTIVE]: The deployment is currently active.}
 {- [`DESTROYED]: An inactive transient deployment.}
 {- [`ERROR]: The deployment experienced an error.}
 {- [`FAILURE]: The deployment has failed.}
 {- [`INACTIVE]: The deployment is inactive.}
 {- [`PENDING]: The deployment is pending.}
 {- [`SUCCESS]: The deployment was successful.}
 {- [`QUEUED]: The deployment has queued}
 {- [`IN_PROGRESS]: The deployment is in progress.}
 {- [`WAITING]: The deployment is waiting.}} *)

type t = Types.deployment_state

let to_string : t -> string = function
  | `ABANDONED -> "ABANDONED"
  | `ACTIVE -> "ACTIVE"
  | `DESTROYED -> "DESTROYED"
  | `ERROR -> "ERROR"
  | `FAILURE -> "FAILURE"
  | `INACTIVE -> "INACTIVE"
  | `PENDING -> "PENDING"
  | `SUCCESS -> "SUCCESS"
  | `QUEUED -> "QUEUED"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `WAITING -> "WAITING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ABANDONED" -> `ABANDONED
  | "ACTIVE" -> `ACTIVE
  | "DESTROYED" -> `DESTROYED
  | "ERROR" -> `ERROR
  | "FAILURE" -> `FAILURE
  | "INACTIVE" -> `INACTIVE
  | "PENDING" -> `PENDING
  | "SUCCESS" -> `SUCCESS
  | "QUEUED" -> `QUEUED
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "WAITING" -> `WAITING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DeploymentState" ~dec:of_string ~enc:to_string
         Jsont.string))
