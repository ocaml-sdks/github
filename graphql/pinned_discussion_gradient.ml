(** The enum [PinnedDiscussionGradient].

Preconfigured gradients that may be used to style discussions pinned within a repository.

{ul
 {- [`RED_ORANGE]: A gradient of red to orange}
 {- [`BLUE_MINT]: A gradient of blue to mint}
 {- [`BLUE_PURPLE]: A gradient of blue to purple}
 {- [`PINK_BLUE]: A gradient of pink to blue}
 {- [`PURPLE_CORAL]: A gradient of purple to coral}} *)

type t = Types.pinned_discussion_gradient

let to_string : t -> string = function
  | `RED_ORANGE -> "RED_ORANGE"
  | `BLUE_MINT -> "BLUE_MINT"
  | `BLUE_PURPLE -> "BLUE_PURPLE"
  | `PINK_BLUE -> "PINK_BLUE"
  | `PURPLE_CORAL -> "PURPLE_CORAL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "RED_ORANGE" -> `RED_ORANGE
  | "BLUE_MINT" -> `BLUE_MINT
  | "BLUE_PURPLE" -> `BLUE_PURPLE
  | "PINK_BLUE" -> `PINK_BLUE
  | "PURPLE_CORAL" -> `PURPLE_CORAL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PinnedDiscussionGradient" ~dec:of_string ~enc:to_string
         Jsont.string))
