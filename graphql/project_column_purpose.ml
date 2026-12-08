(** The enum [ProjectColumnPurpose].

The semantic purpose of the column - todo, in progress, or done.

{ul
 {- [`TODO]: The column contains cards still to be worked on}
 {- [`IN_PROGRESS]: The column contains cards which are currently being worked on}
 {- [`DONE]: The column contains cards which are complete}} *)

type t = Types.project_column_purpose

let to_string : t -> string = function
  | `TODO -> "TODO"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `DONE -> "DONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TODO" -> `TODO
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "DONE" -> `DONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectColumnPurpose" ~dec:of_string ~enc:to_string
         Jsont.string))
