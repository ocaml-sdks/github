(** The enum [ReactionContent].

Emojis that can be attached to Issues, Pull Requests and Comments.

{ul
 {- [`THUMBS_UP]: Represents the [:+1:] emoji.}
 {- [`THUMBS_DOWN]: Represents the [:-1:] emoji.}
 {- [`LAUGH]: Represents the [:laugh:] emoji.}
 {- [`HOORAY]: Represents the [:hooray:] emoji.}
 {- [`CONFUSED]: Represents the [:confused:] emoji.}
 {- [`HEART]: Represents the [:heart:] emoji.}
 {- [`ROCKET]: Represents the [:rocket:] emoji.}
 {- [`EYES]: Represents the [:eyes:] emoji.}} *)

type t = Types.reaction_content

let to_string : t -> string = function
  | `THUMBS_UP -> "THUMBS_UP"
  | `THUMBS_DOWN -> "THUMBS_DOWN"
  | `LAUGH -> "LAUGH"
  | `HOORAY -> "HOORAY"
  | `CONFUSED -> "CONFUSED"
  | `HEART -> "HEART"
  | `ROCKET -> "ROCKET"
  | `EYES -> "EYES"
  | `Unknown s -> s

let of_string : string -> t = function
  | "THUMBS_UP" -> `THUMBS_UP
  | "THUMBS_DOWN" -> `THUMBS_DOWN
  | "LAUGH" -> `LAUGH
  | "HOORAY" -> `HOORAY
  | "CONFUSED" -> `CONFUSED
  | "HEART" -> `HEART
  | "ROCKET" -> `ROCKET
  | "EYES" -> `EYES
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ReactionContent" ~dec:of_string ~enc:to_string
         Jsont.string))
