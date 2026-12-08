(** The enum [MergeQueueEntryState].

The possible states for a merge queue entry.

{ul
 {- [`QUEUED]: The entry is currently queued.}
 {- [`AWAITING_CHECKS]: The entry is currently waiting for checks to pass.}
 {- [`MERGEABLE]: The entry is currently mergeable.}
 {- [`UNMERGEABLE]: The entry is currently unmergeable.}
 {- [`LOCKED]: The entry is currently locked.}} *)

type t = Types.merge_queue_entry_state

let to_string : t -> string = function
  | `QUEUED -> "QUEUED"
  | `AWAITING_CHECKS -> "AWAITING_CHECKS"
  | `MERGEABLE -> "MERGEABLE"
  | `UNMERGEABLE -> "UNMERGEABLE"
  | `LOCKED -> "LOCKED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "QUEUED" -> `QUEUED
  | "AWAITING_CHECKS" -> `AWAITING_CHECKS
  | "MERGEABLE" -> `MERGEABLE
  | "UNMERGEABLE" -> `UNMERGEABLE
  | "LOCKED" -> `LOCKED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MergeQueueEntryState" ~dec:of_string ~enc:to_string
         Jsont.string))
