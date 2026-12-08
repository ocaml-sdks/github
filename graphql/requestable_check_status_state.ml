(** The enum [RequestableCheckStatusState].

The possible states that can be requested when creating a check run.

{ul
 {- [`QUEUED]: The check suite or run has been queued.}
 {- [`IN_PROGRESS]: The check suite or run is in progress.}
 {- [`COMPLETED]: The check suite or run has been completed.}
 {- [`WAITING]: The check suite or run is in waiting state.}
 {- [`PENDING]: The check suite or run is in pending state.}} *)

type t = Types.requestable_check_status_state

let to_string : t -> string = function
  | `QUEUED -> "QUEUED"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `COMPLETED -> "COMPLETED"
  | `WAITING -> "WAITING"
  | `PENDING -> "PENDING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "QUEUED" -> `QUEUED
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "COMPLETED" -> `COMPLETED
  | "WAITING" -> `WAITING
  | "PENDING" -> `PENDING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RequestableCheckStatusState" ~dec:of_string
         ~enc:to_string Jsont.string))
