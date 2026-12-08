(** The enum [CommitContributionOrderField].

Properties by which commit contribution connections can be ordered.

{ul
 {- [`OCCURRED_AT]: Order commit contributions by when they were made.}
 {- [`COMMIT_COUNT]: Order commit contributions by how many commits they represent.}} *)

type t = Types.commit_contribution_order_field

let to_string : t -> string = function
  | `OCCURRED_AT -> "OCCURRED_AT"
  | `COMMIT_COUNT -> "COMMIT_COUNT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OCCURRED_AT" -> `OCCURRED_AT
  | "COMMIT_COUNT" -> `COMMIT_COUNT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CommitContributionOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
