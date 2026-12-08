(** The enum [PullRequestUpdateState].

The possible target states when updating a pull request.

{ul
 {- [`OPEN]: A pull request that is still open.}
 {- [`CLOSED]: A pull request that has been closed without being merged.}} *)

type t = Types.pull_request_update_state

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
      (Jsont.map ~kind:"PullRequestUpdateState" ~dec:of_string ~enc:to_string
         Jsont.string))
