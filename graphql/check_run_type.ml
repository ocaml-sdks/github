(** The enum [CheckRunType].

The possible types of check runs.

{ul
 {- [`ALL]: Every check run available.}
 {- [`LATEST]: The latest check run.}} *)

type t = Types.check_run_type

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `LATEST -> "LATEST"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "LATEST" -> `LATEST
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CheckRunType" ~dec:of_string ~enc:to_string Jsont.string))
