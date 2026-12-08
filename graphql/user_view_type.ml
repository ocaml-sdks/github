(** The enum [UserViewType].

Whether a user being viewed contains public or private information.

{ul
 {- [`PUBLIC]: A user that is publicly visible.}
 {- [`PRIVATE]: A user containing information only visible to the authenticated user.}} *)

type t = Types.user_view_type

let to_string : t -> string = function
  | `PUBLIC -> "PUBLIC"
  | `PRIVATE -> "PRIVATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PUBLIC" -> `PUBLIC
  | "PRIVATE" -> `PRIVATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"UserViewType" ~dec:of_string ~enc:to_string Jsont.string))
