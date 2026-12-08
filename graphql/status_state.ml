(** The enum [StatusState].

The possible commit status states.

{ul
 {- [`EXPECTED]: Status is expected.}
 {- [`ERROR]: Status is errored.}
 {- [`FAILURE]: Status is failing.}
 {- [`PENDING]: Status is pending.}
 {- [`SUCCESS]: Status is successful.}} *)

type t = Types.status_state

let to_string : t -> string = function
  | `EXPECTED -> "EXPECTED"
  | `ERROR -> "ERROR"
  | `FAILURE -> "FAILURE"
  | `PENDING -> "PENDING"
  | `SUCCESS -> "SUCCESS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EXPECTED" -> `EXPECTED
  | "ERROR" -> `ERROR
  | "FAILURE" -> `FAILURE
  | "PENDING" -> `PENDING
  | "SUCCESS" -> `SUCCESS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"StatusState" ~dec:of_string ~enc:to_string Jsont.string))
