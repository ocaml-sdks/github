(** The enum [IssueClosedStateReason].

The possible state reasons of a closed issue.

{ul
 {- [`COMPLETED]: An issue that has been closed as completed}
 {- [`NOT_PLANNED]: An issue that has been closed as not planned}
 {- [`DUPLICATE]: An issue that has been closed as a duplicate}} *)

type t = Types.issue_closed_state_reason

let to_string : t -> string = function
  | `COMPLETED -> "COMPLETED"
  | `NOT_PLANNED -> "NOT_PLANNED"
  | `DUPLICATE -> "DUPLICATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "COMPLETED" -> `COMPLETED
  | "NOT_PLANNED" -> `NOT_PLANNED
  | "DUPLICATE" -> `DUPLICATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueClosedStateReason" ~dec:of_string ~enc:to_string
         Jsont.string))
