(** The enum [ActorType].

The actor's type.

{ul
 {- [`USER]: Indicates a user actor.}
 {- [`TEAM]: Indicates a team actor.}} *)

type t = Types.actor_type

let to_string : t -> string = function
  | `USER -> "USER"
  | `TEAM -> "TEAM"
  | `Unknown s -> s

let of_string : string -> t = function
  | "USER" -> `USER
  | "TEAM" -> `TEAM
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ActorType" ~dec:of_string ~enc:to_string Jsont.string))
