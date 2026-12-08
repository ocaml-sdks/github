(** The enum [ProjectV2ItemArchivedState].

The possible archived states of a [ProjectV2Item].

{ul
 {- [`ARCHIVED]: A project item that is archived}
 {- [`NOT_ARCHIVED]: A project item that is not archived}} *)

type t = Types.project_v2_item_archived_state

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
      (Jsont.map ~kind:"ProjectV2ItemArchivedState" ~dec:of_string
         ~enc:to_string Jsont.string))
