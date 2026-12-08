(** The enum [TeamReviewAssignmentAlgorithm].

The possible team review assignment algorithms

{ul
 {- [`ROUND_ROBIN]: Alternate reviews between each team member}
 {- [`LOAD_BALANCE]: Balance review load across the entire team}} *)

type t = Types.team_review_assignment_algorithm

let to_string : t -> string = function
  | `ROUND_ROBIN -> "ROUND_ROBIN"
  | `LOAD_BALANCE -> "LOAD_BALANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ROUND_ROBIN" -> `ROUND_ROBIN
  | "LOAD_BALANCE" -> `LOAD_BALANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamReviewAssignmentAlgorithm" ~dec:of_string
         ~enc:to_string Jsont.string))
