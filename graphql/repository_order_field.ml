(** The enum [RepositoryOrderField].

Properties by which repository connections can be ordered.

{ul
 {- [`CREATED_AT]: Order repositories by creation time}
 {- [`UPDATED_AT]: Order repositories by update time}
 {- [`PUSHED_AT]: Order repositories by push time}
 {- [`NAME]: Order repositories by name}
 {- [`STARGAZERS]: Order repositories by number of stargazers}} *)

type t = Types.repository_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `UPDATED_AT -> "UPDATED_AT"
  | `PUSHED_AT -> "PUSHED_AT"
  | `NAME -> "NAME"
  | `STARGAZERS -> "STARGAZERS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "UPDATED_AT" -> `UPDATED_AT
  | "PUSHED_AT" -> `PUSHED_AT
  | "NAME" -> `NAME
  | "STARGAZERS" -> `STARGAZERS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
