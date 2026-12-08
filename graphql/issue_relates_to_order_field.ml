(** The enum [IssueRelatesToOrderField].

Properties by which related issues can be ordered.

{ul
 {- [`RELATES_TO_ADDED_AT]: Order related issues by time of when the relates-to relationship was added}
 {- [`CREATED_AT]: Order related issues by the creation time of the related issue}} *)

type t = Types.issue_relates_to_order_field

let to_string : t -> string = function
  | `RELATES_TO_ADDED_AT -> "RELATES_TO_ADDED_AT"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "RELATES_TO_ADDED_AT" -> `RELATES_TO_ADDED_AT
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueRelatesToOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
