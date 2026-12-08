(** The enum [ProjectV2WorkflowsOrderField].

Properties by which project workflows can be ordered.

{ul
 {- [`NAME]: The name of the workflow}
 {- [`NUMBER]: The number of the workflow}
 {- [`UPDATED_AT]: The date and time of the workflow update}
 {- [`CREATED_AT]: The date and time of the workflow creation}} *)

type t = Types.project_v2_workflows_order_field

let to_string : t -> string = function
  | `NAME -> "NAME"
  | `NUMBER -> "NUMBER"
  | `UPDATED_AT -> "UPDATED_AT"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NAME" -> `NAME
  | "NUMBER" -> `NUMBER
  | "UPDATED_AT" -> `UPDATED_AT
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2WorkflowsOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
