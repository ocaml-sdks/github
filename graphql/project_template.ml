(** The enum [ProjectTemplate].

GitHub-provided templates for Projects

{ul
 {- [`BASIC_KANBAN]: Create a board with columns for To do, In progress and Done.}
 {- [`AUTOMATED_KANBAN_V2]: Create a board with v2 triggers to automatically move cards across To do, In progress and Done columns.}
 {- [`AUTOMATED_REVIEWS_KANBAN]: Create a board with triggers to automatically move cards across columns with review automation.}
 {- [`BUG_TRIAGE]: Create a board to triage and prioritize bugs with To do, priority, and Done columns.}} *)

type t = Types.project_template

let to_string : t -> string = function
  | `BASIC_KANBAN -> "BASIC_KANBAN"
  | `AUTOMATED_KANBAN_V2 -> "AUTOMATED_KANBAN_V2"
  | `AUTOMATED_REVIEWS_KANBAN -> "AUTOMATED_REVIEWS_KANBAN"
  | `BUG_TRIAGE -> "BUG_TRIAGE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "BASIC_KANBAN" -> `BASIC_KANBAN
  | "AUTOMATED_KANBAN_V2" -> `AUTOMATED_KANBAN_V2
  | "AUTOMATED_REVIEWS_KANBAN" -> `AUTOMATED_REVIEWS_KANBAN
  | "BUG_TRIAGE" -> `BUG_TRIAGE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectTemplate" ~dec:of_string ~enc:to_string
         Jsont.string))
