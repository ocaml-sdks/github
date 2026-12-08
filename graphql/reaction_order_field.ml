(** The enum [ReactionOrderField].

A list of fields that reactions can be ordered by.

{ul
 {- [`CREATED_AT]: Allows ordering a list of reactions by when they were created.}} *)

type t = Types.reaction_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ReactionOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
