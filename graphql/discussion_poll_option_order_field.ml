(** The enum [DiscussionPollOptionOrderField].

Properties by which discussion poll option connections can be ordered.

{ul
 {- [`AUTHORED_ORDER]: Order poll options by the order that the poll author specified when creating the poll.}
 {- [`VOTE_COUNT]: Order poll options by the number of votes it has.}} *)

type t = Types.discussion_poll_option_order_field

let to_string : t -> string = function
  | `AUTHORED_ORDER -> "AUTHORED_ORDER"
  | `VOTE_COUNT -> "VOTE_COUNT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "AUTHORED_ORDER" -> `AUTHORED_ORDER
  | "VOTE_COUNT" -> `VOTE_COUNT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscussionPollOptionOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
