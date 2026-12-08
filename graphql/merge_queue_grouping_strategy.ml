(** The enum [MergeQueueGroupingStrategy].

When set to ALLGREEN, the merge commit created by merge queue for each PR in the group must pass all required checks to merge. When set to HEADGREEN, only the commit at the head of the merge group, i.e. the commit containing changes from all of the PRs in the group, must pass its required checks to merge.

{ul
 {- [`ALLGREEN]: The merge commit created by merge queue for each PR in the group must pass all required checks to merge}
 {- [`HEADGREEN]: Only the commit at the head of the merge group must pass its required checks to merge.}} *)

type t = Types.merge_queue_grouping_strategy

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
      (Jsont.map ~kind:"MergeQueueGroupingStrategy" ~dec:of_string
         ~enc:to_string Jsont.string))
