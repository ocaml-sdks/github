(** The enum [UserStatusOrderField].

Properties by which user status connections can be ordered.

{ul
 {- [`UPDATED_AT]: Order user statuses by when they were updated.}} *)

type t = Types.user_status_order_field

let to_string : t -> string = function
  | `UPDATED_AT -> "UPDATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UPDATED_AT" -> `UPDATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"UserStatusOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
