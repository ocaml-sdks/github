(** The enum [DeploymentStatusState].

The possible states for a deployment status.

{ul
 {- [`PENDING]: The deployment is pending.}
 {- [`SUCCESS]: The deployment was successful.}
 {- [`FAILURE]: The deployment has failed.}
 {- [`INACTIVE]: The deployment is inactive.}
 {- [`ERROR]: The deployment experienced an error.}
 {- [`QUEUED]: The deployment is queued}
 {- [`IN_PROGRESS]: The deployment is in progress.}
 {- [`WAITING]: The deployment is waiting.}} *)

type t = Types.deployment_status_state

let to_string : t -> string = function
  | `PENDING -> "PENDING"
  | `SUCCESS -> "SUCCESS"
  | `FAILURE -> "FAILURE"
  | `INACTIVE -> "INACTIVE"
  | `ERROR -> "ERROR"
  | `QUEUED -> "QUEUED"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `WAITING -> "WAITING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PENDING" -> `PENDING
  | "SUCCESS" -> `SUCCESS
  | "FAILURE" -> `FAILURE
  | "INACTIVE" -> `INACTIVE
  | "ERROR" -> `ERROR
  | "QUEUED" -> `QUEUED
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "WAITING" -> `WAITING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DeploymentStatusState" ~dec:of_string ~enc:to_string
         Jsont.string))
