(** The enum [ProjectCardArchivedState].

The possible archived states of a project card.

{ul
 {- [`ARCHIVED]: A project card that is archived}
 {- [`NOT_ARCHIVED]: A project card that is not archived}} *)

type t = Types.project_card_archived_state

let to_string : t -> string = function
  | `ARCHIVED -> "ARCHIVED"
  | `NOT_ARCHIVED -> "NOT_ARCHIVED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ARCHIVED" -> `ARCHIVED
  | "NOT_ARCHIVED" -> `NOT_ARCHIVED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectCardArchivedState" ~dec:of_string ~enc:to_string
         Jsont.string))
