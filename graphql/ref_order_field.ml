(** The enum [RefOrderField].

Properties by which ref connections can be ordered.

{ul
 {- [`TAG_COMMIT_DATE]: Order refs by underlying commit date if the ref prefix is refs/tags/}
 {- [`ALPHABETICAL]: Order refs by their alphanumeric name}} *)

type t = Types.ref_order_field

let to_string : t -> string = function
  | `TAG_COMMIT_DATE -> "TAG_COMMIT_DATE"
  | `ALPHABETICAL -> "ALPHABETICAL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TAG_COMMIT_DATE" -> `TAG_COMMIT_DATE
  | "ALPHABETICAL" -> `ALPHABETICAL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RefOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
