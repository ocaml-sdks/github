(** The enum [ProjectV2ViewLayout].

The layout of a project v2 view.

{ul
 {- [`BOARD_LAYOUT]: Board layout}
 {- [`TABLE_LAYOUT]: Table layout}
 {- [`ROADMAP_LAYOUT]: Roadmap layout}} *)

type t = Types.project_v2_view_layout

let to_string : t -> string = function
  | `BOARD_LAYOUT -> "BOARD_LAYOUT"
  | `TABLE_LAYOUT -> "TABLE_LAYOUT"
  | `ROADMAP_LAYOUT -> "ROADMAP_LAYOUT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "BOARD_LAYOUT" -> `BOARD_LAYOUT
  | "TABLE_LAYOUT" -> `TABLE_LAYOUT
  | "ROADMAP_LAYOUT" -> `ROADMAP_LAYOUT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2ViewLayout" ~dec:of_string ~enc:to_string
         Jsont.string))
