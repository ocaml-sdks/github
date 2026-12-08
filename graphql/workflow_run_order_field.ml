(** The enum [WorkflowRunOrderField].

Properties by which workflow run connections can be ordered.

{ul
 {- [`CREATED_AT]: Order workflow runs by most recently created}} *)

type t = Types.workflow_run_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"WorkflowRunOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
