(** The enum [PinnedDiscussionPattern].

Preconfigured background patterns that may be used to style discussions pinned within a repository.

{ul
 {- [`DOT_FILL]: A solid dot pattern}
 {- [`PLUS]: A plus sign pattern}
 {- [`ZAP]: A lightning bolt pattern}
 {- [`CHEVRON_UP]: An upward-facing chevron pattern}
 {- [`DOT]: A hollow dot pattern}
 {- [`HEART_FILL]: A heart pattern}} *)

type t = Types.pinned_discussion_pattern

let to_string : t -> string = function
  | `DOT_FILL -> "DOT_FILL"
  | `PLUS -> "PLUS"
  | `ZAP -> "ZAP"
  | `CHEVRON_UP -> "CHEVRON_UP"
  | `DOT -> "DOT"
  | `HEART_FILL -> "HEART_FILL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DOT_FILL" -> `DOT_FILL
  | "PLUS" -> `PLUS
  | "ZAP" -> `ZAP
  | "CHEVRON_UP" -> `CHEVRON_UP
  | "DOT" -> `DOT
  | "HEART_FILL" -> `HEART_FILL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PinnedDiscussionPattern" ~dec:of_string ~enc:to_string
         Jsont.string))
