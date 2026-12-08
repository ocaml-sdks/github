(** The enum [RepositorySuggestedActorFilter].

The possible filters for suggested actors in a repository

{ul
 {- [`CAN_BE_ASSIGNED]: Actors that can be assigned to issues and pull requests}
 {- [`CAN_BE_AUTHOR]: Actors that can be the author of issues and pull requests}} *)

type t = Types.repository_suggested_actor_filter

let to_string : t -> string = function
  | `CAN_BE_ASSIGNED -> "CAN_BE_ASSIGNED"
  | `CAN_BE_AUTHOR -> "CAN_BE_AUTHOR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CAN_BE_ASSIGNED" -> `CAN_BE_ASSIGNED
  | "CAN_BE_AUTHOR" -> `CAN_BE_AUTHOR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositorySuggestedActorFilter" ~dec:of_string
         ~enc:to_string Jsont.string))
