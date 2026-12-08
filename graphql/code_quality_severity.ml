(** The enum [CodeQualitySeverity].

The lowest severity level at which code quality reviews need to be resolved before commits can be merged.

{ul
 {- [`ERRORS]: Errors}
 {- [`WARNINGS]: Warnings and higher}
 {- [`NOTES]: Notes and higher}
 {- [`ALL]: All}} *)

type t = Types.code_quality_severity

let to_string : t -> string = function
  | `ERRORS -> "ERRORS"
  | `WARNINGS -> "WARNINGS"
  | `NOTES -> "NOTES"
  | `ALL -> "ALL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ERRORS" -> `ERRORS
  | "WARNINGS" -> `WARNINGS
  | "NOTES" -> `NOTES
  | "ALL" -> `ALL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CodeQualitySeverity" ~dec:of_string ~enc:to_string
         Jsont.string))
