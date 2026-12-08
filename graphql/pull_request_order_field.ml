(** The enum [PullRequestOrderField].

Properties by which pull_requests connections can be ordered.

{ul
 {- [`CREATED_AT]: Order pull_requests by creation time}
 {- [`UPDATED_AT]: Order pull_requests by update time}} *)

type t = Types.pull_request_order_field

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
      (Jsont.map ~kind:"PullRequestOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
