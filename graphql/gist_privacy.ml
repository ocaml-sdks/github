(** The enum [GistPrivacy].

The privacy of a Gist

{ul
 {- [`PUBLIC]: Public}
 {- [`SECRET]: Secret}
 {- [`ALL]: Gists that are public and secret}} *)

type t = Types.gist_privacy

let to_string : t -> string = function
  | `PUBLIC -> "PUBLIC"
  | `SECRET -> "SECRET"
  | `ALL -> "ALL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PUBLIC" -> `PUBLIC
  | "SECRET" -> `SECRET
  | "ALL" -> `ALL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"GistPrivacy" ~dec:of_string ~enc:to_string Jsont.string))
