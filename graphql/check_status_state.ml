(** The enum [CheckStatusState].

The possible states for a check suite or run status.

{ul
 {- [`REQUESTED]: The check suite or run has been requested.}
 {- [`QUEUED]: The check suite or run has been queued.}
 {- [`IN_PROGRESS]: The check suite or run is in progress.}
 {- [`COMPLETED]: The check suite or run has been completed.}
 {- [`WAITING]: The check suite or run is in waiting state.}
 {- [`PENDING]: The check suite or run is in pending state.}} *)

type t = Types.check_status_state

let to_string : t -> string = function
  | `REQUESTED -> "REQUESTED"
  | `QUEUED -> "QUEUED"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `COMPLETED -> "COMPLETED"
  | `WAITING -> "WAITING"
  | `PENDING -> "PENDING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "REQUESTED" -> `REQUESTED
  | "QUEUED" -> `QUEUED
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "COMPLETED" -> `COMPLETED
  | "WAITING" -> `WAITING
  | "PENDING" -> `PENDING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CheckStatusState" ~dec:of_string ~enc:to_string
         Jsont.string))
