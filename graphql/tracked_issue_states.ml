(** The enum [TrackedIssueStates].

The possible states of a tracked issue.

{ul
 {- [`OPEN]: The tracked issue is open}
 {- [`CLOSED]: The tracked issue is closed}} *)

type t = Types.tracked_issue_states

let to_string : t -> string = function
  | `OPEN -> "OPEN"
  | `CLOSED -> "CLOSED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OPEN" -> `OPEN
  | "CLOSED" -> `CLOSED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TrackedIssueStates" ~dec:of_string ~enc:to_string
         Jsont.string))
