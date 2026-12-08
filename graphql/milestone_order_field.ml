(** The enum [MilestoneOrderField].

Properties by which milestone connections can be ordered.

{ul
 {- [`DUE_DATE]: Order milestones by when they are due.}
 {- [`CREATED_AT]: Order milestones by when they were created.}
 {- [`UPDATED_AT]: Order milestones by when they were last updated.}
 {- [`NUMBER]: Order milestones by their number.}} *)

type t = Types.milestone_order_field

let to_string : t -> string = function
  | `DUE_DATE -> "DUE_DATE"
  | `CREATED_AT -> "CREATED_AT"
  | `UPDATED_AT -> "UPDATED_AT"
  | `NUMBER -> "NUMBER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DUE_DATE" -> `DUE_DATE
  | "CREATED_AT" -> `CREATED_AT
  | "UPDATED_AT" -> `UPDATED_AT
  | "NUMBER" -> `NUMBER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MilestoneOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
