(** The enum [ComparisonStatus].

The status of a git comparison between two refs.

{ul
 {- [`DIVERGED]: The head ref is both ahead and behind of the base ref, indicating git history has diverged.}
 {- [`AHEAD]: The head ref is ahead of the base ref.}
 {- [`BEHIND]: The head ref is behind the base ref.}
 {- [`IDENTICAL]: The head ref and base ref are identical.}} *)

type t = Types.comparison_status

let to_string : t -> string = function
  | `DIVERGED -> "DIVERGED"
  | `AHEAD -> "AHEAD"
  | `BEHIND -> "BEHIND"
  | `IDENTICAL -> "IDENTICAL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DIVERGED" -> `DIVERGED
  | "AHEAD" -> `AHEAD
  | "BEHIND" -> `BEHIND
  | "IDENTICAL" -> `IDENTICAL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ComparisonStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
