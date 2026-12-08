(** The enum [MergeQueueMergeMethod].

Method to use when merging changes from queued pull requests.

{ul
 {- [`MERGE]: Merge commit}
 {- [`SQUASH]: Squash and merge}
 {- [`REBASE]: Rebase and merge}} *)

type t = Types.merge_queue_merge_method

let to_string : t -> string = function
  | `MERGE -> "MERGE"
  | `SQUASH -> "SQUASH"
  | `REBASE -> "REBASE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MERGE" -> `MERGE
  | "SQUASH" -> `SQUASH
  | "REBASE" -> `REBASE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MergeQueueMergeMethod" ~dec:of_string ~enc:to_string
         Jsont.string))
