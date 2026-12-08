(** The enum [IssueStateReason].

The possible state reasons of an issue.

{ul
 {- [`REOPENED]: An issue that has been reopened}
 {- [`NOT_PLANNED]: An issue that has been closed as not planned}
 {- [`COMPLETED]: An issue that has been closed as completed}
 {- [`DUPLICATE]: An issue that has been closed as a duplicate.}} *)

type t = Types.issue_state_reason

let to_string : t -> string = function
  | `REOPENED -> "REOPENED"
  | `NOT_PLANNED -> "NOT_PLANNED"
  | `COMPLETED -> "COMPLETED"
  | `DUPLICATE -> "DUPLICATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "REOPENED" -> `REOPENED
  | "NOT_PLANNED" -> `NOT_PLANNED
  | "COMPLETED" -> `COMPLETED
  | "DUPLICATE" -> `DUPLICATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueStateReason" ~dec:of_string ~enc:to_string
         Jsont.string))
