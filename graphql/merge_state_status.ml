(** The enum [MergeStateStatus].

Detailed status information about a pull request merge.

{ul
 {- [`DIRTY]: The merge commit cannot be cleanly created.}
 {- [`UNKNOWN]: The state cannot currently be determined.}
 {- [`BLOCKED]: The merge is blocked.}
 {- [`BEHIND]: The head ref is out of date.}
 {- [`DRAFT]: The merge is blocked due to the pull request being a draft.}
 {- [`UNSTABLE]: Mergeable with non-passing commit status.}
 {- [`HAS_HOOKS]: Mergeable with passing commit status and pre-receive hooks.}
 {- [`CLEAN]: Mergeable and passing commit status.}} *)

type t = Types.merge_state_status

let to_string : t -> string = function
  | `DIRTY -> "DIRTY"
  | `UNKNOWN -> "UNKNOWN"
  | `BLOCKED -> "BLOCKED"
  | `BEHIND -> "BEHIND"
  | `DRAFT -> "DRAFT"
  | `UNSTABLE -> "UNSTABLE"
  | `HAS_HOOKS -> "HAS_HOOKS"
  | `CLEAN -> "CLEAN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DIRTY" -> `DIRTY
  | "UNKNOWN" -> `UNKNOWN
  | "BLOCKED" -> `BLOCKED
  | "BEHIND" -> `BEHIND
  | "DRAFT" -> `DRAFT
  | "UNSTABLE" -> `UNSTABLE
  | "HAS_HOOKS" -> `HAS_HOOKS
  | "CLEAN" -> `CLEAN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MergeStateStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
