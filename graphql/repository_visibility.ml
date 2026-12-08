(** The enum [RepositoryVisibility].

The repository's visibility level.

{ul
 {- [`PRIVATE]: The repository is visible only to those with explicit access.}
 {- [`PUBLIC]: The repository is visible to everyone.}
 {- [`INTERNAL]: The repository is visible only to users in the same enterprise.}} *)

type t = Types.repository_visibility

let to_string : t -> string = function
  | `PRIVATE -> "PRIVATE"
  | `PUBLIC -> "PUBLIC"
  | `INTERNAL -> "INTERNAL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PRIVATE" -> `PRIVATE
  | "PUBLIC" -> `PUBLIC
  | "INTERNAL" -> `INTERNAL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryVisibility" ~dec:of_string ~enc:to_string
         Jsont.string))
