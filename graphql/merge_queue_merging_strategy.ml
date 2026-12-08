(** The enum [MergeQueueMergingStrategy].

The possible merging strategies for a merge queue.

{ul
 {- [`ALLGREEN]: Entries only allowed to merge if they are passing.}
 {- [`HEADGREEN]: Failing Entires are allowed to merge if they are with a passing entry.}} *)

type t = Types.merge_queue_merging_strategy

let to_string : t -> string = function
  | `ALLGREEN -> "ALLGREEN"
  | `HEADGREEN -> "HEADGREEN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALLGREEN" -> `ALLGREEN
  | "HEADGREEN" -> `HEADGREEN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MergeQueueMergingStrategy" ~dec:of_string ~enc:to_string
         Jsont.string))
