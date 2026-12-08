(** The enum [FileViewedState].

The possible viewed states of a file .

{ul
 {- [`DISMISSED]: The file has new changes since last viewed.}
 {- [`VIEWED]: The file has been marked as viewed.}
 {- [`UNVIEWED]: The file has not been marked as viewed.}} *)

type t = Types.file_viewed_state

let to_string : t -> string = function
  | `DISMISSED -> "DISMISSED"
  | `VIEWED -> "VIEWED"
  | `UNVIEWED -> "UNVIEWED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DISMISSED" -> `DISMISSED
  | "VIEWED" -> `VIEWED
  | "UNVIEWED" -> `UNVIEWED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FileViewedState" ~dec:of_string ~enc:to_string
         Jsont.string))
