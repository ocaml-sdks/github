(** The enum [MergeableState].

Whether or not a PullRequest can be merged.

{ul
 {- [`MERGEABLE]: The pull request can be merged.}
 {- [`CONFLICTING]: The pull request cannot be merged due to merge conflicts.}
 {- [`UNKNOWN]: The mergeability of the pull request is still being calculated.}} *)

type t = Types.mergeable_state

let to_string : t -> string = function
  | `MERGEABLE -> "MERGEABLE"
  | `CONFLICTING -> "CONFLICTING"
  | `UNKNOWN -> "UNKNOWN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MERGEABLE" -> `MERGEABLE
  | "CONFLICTING" -> `CONFLICTING
  | "UNKNOWN" -> `UNKNOWN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MergeableState" ~dec:of_string ~enc:to_string
         Jsont.string))
