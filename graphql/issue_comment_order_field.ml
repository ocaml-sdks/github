(** The enum [IssueCommentOrderField].

Properties by which issue comment connections can be ordered.

{ul
 {- [`UPDATED_AT]: Order issue comments by update time}} *)

type t = Types.issue_comment_order_field

let to_string : t -> string = function
  | `UPDATED_AT -> "UPDATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UPDATED_AT" -> `UPDATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueCommentOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
