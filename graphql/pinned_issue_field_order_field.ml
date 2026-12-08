(** The enum [PinnedIssueFieldOrderField].

Properties by which pinned issue fields can be ordered.

{ul
 {- [`POSITION]: Order pinned issue fields by their configured pinned position.}} *)

type t = Types.pinned_issue_field_order_field

let to_string : t -> string = function
  | `POSITION -> "POSITION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "POSITION" -> `POSITION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PinnedIssueFieldOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
