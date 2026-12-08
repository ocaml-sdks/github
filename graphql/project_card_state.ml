(** The enum [ProjectCardState].

Various content states of a ProjectCard

{ul
 {- [`CONTENT_ONLY]: The card has content only.}
 {- [`NOTE_ONLY]: The card has a note only.}
 {- [`REDACTED]: The card is redacted.}} *)

type t = Types.project_card_state

let to_string : t -> string = function
  | `CONTENT_ONLY -> "CONTENT_ONLY"
  | `NOTE_ONLY -> "NOTE_ONLY"
  | `REDACTED -> "REDACTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CONTENT_ONLY" -> `CONTENT_ONLY
  | "NOTE_ONLY" -> `NOTE_ONLY
  | "REDACTED" -> `REDACTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectCardState" ~dec:of_string ~enc:to_string
         Jsont.string))
