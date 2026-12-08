(** The enum [IssueDependencyOrderField].

Properties by which issue dependencies can be ordered.

{ul
 {- [`DEPENDENCY_ADDED_AT]: Order issue dependencies by time of when the dependency relationship was added}
 {- [`CREATED_AT]: Order issue dependencies by the creation time of the dependent issue}} *)

type t = Types.issue_dependency_order_field

let to_string : t -> string = function
  | `DEPENDENCY_ADDED_AT -> "DEPENDENCY_ADDED_AT"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DEPENDENCY_ADDED_AT" -> `DEPENDENCY_ADDED_AT
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueDependencyOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
