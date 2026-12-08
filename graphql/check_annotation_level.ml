(** The enum [CheckAnnotationLevel].

Represents an annotation's information level.

{ul
 {- [`FAILURE]: An annotation indicating an inescapable error.}
 {- [`NOTICE]: An annotation indicating some information.}
 {- [`WARNING]: An annotation indicating an ignorable error.}} *)

type t = Types.check_annotation_level

let to_string : t -> string = function
  | `FAILURE -> "FAILURE"
  | `NOTICE -> "NOTICE"
  | `WARNING -> "WARNING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "FAILURE" -> `FAILURE
  | "NOTICE" -> `NOTICE
  | "WARNING" -> `WARNING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CheckAnnotationLevel" ~dec:of_string ~enc:to_string
         Jsont.string))
