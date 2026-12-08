(** The enum [IssueFieldSingleSelectOptionColor].

The display color of a single-select field option.

{ul
 {- [`GRAY]: gray}
 {- [`BLUE]: blue}
 {- [`GREEN]: green}
 {- [`YELLOW]: yellow}
 {- [`ORANGE]: orange}
 {- [`RED]: red}
 {- [`PINK]: pink}
 {- [`PURPLE]: purple}} *)

type t = Types.issue_field_single_select_option_color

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
      (Jsont.map ~kind:"IssueFieldSingleSelectOptionColor" ~dec:of_string
         ~enc:to_string Jsont.string))
