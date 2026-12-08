(** The enum [DiscussionOrderField].

Properties by which discussion connections can be ordered.

{ul
 {- [`CREATED_AT]: Order discussions by creation time.}
 {- [`UPDATED_AT]: Order discussions by most recent modification time.}} *)

type t = Types.discussion_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `UPDATED_AT -> "UPDATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "UPDATED_AT" -> `UPDATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscussionOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
