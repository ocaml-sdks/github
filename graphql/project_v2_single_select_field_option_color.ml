(** The enum [ProjectV2SingleSelectFieldOptionColor].

The display color of a single-select field option.

{ul
 {- [`GRAY]: GRAY}
 {- [`BLUE]: BLUE}
 {- [`GREEN]: GREEN}
 {- [`YELLOW]: YELLOW}
 {- [`ORANGE]: ORANGE}
 {- [`RED]: RED}
 {- [`PINK]: PINK}
 {- [`PURPLE]: PURPLE}} *)

type t = Types.project_v2_single_select_field_option_color

let to_string : t -> string = function
  | `GRAY -> "GRAY"
  | `BLUE -> "BLUE"
  | `GREEN -> "GREEN"
  | `YELLOW -> "YELLOW"
  | `ORANGE -> "ORANGE"
  | `RED -> "RED"
  | `PINK -> "PINK"
  | `PURPLE -> "PURPLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "GRAY" -> `GRAY
  | "BLUE" -> `BLUE
  | "GREEN" -> `GREEN
  | "YELLOW" -> `YELLOW
  | "ORANGE" -> `ORANGE
  | "RED" -> `RED
  | "PINK" -> `PINK
  | "PURPLE" -> `PURPLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2SingleSelectFieldOptionColor" ~dec:of_string
         ~enc:to_string Jsont.string))
