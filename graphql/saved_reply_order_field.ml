(** The enum [SavedReplyOrderField].

Properties by which saved reply connections can be ordered.

{ul
 {- [`UPDATED_AT]: Order saved reply by when they were updated.}} *)

type t = Types.saved_reply_order_field

let to_string : t -> string = function
  | `UPDATED_AT -> "UPDATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UPDATED_AT" -> `UPDATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SavedReplyOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
