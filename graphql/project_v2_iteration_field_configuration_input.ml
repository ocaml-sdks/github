(** The input object [ProjectV2IterationFieldConfigurationInput].

Represents an iteration field configuration. *)

open Graphql_select

type t = Types.project_v2_iteration_field_configuration_input

(** [make ()] is the input object with the fields given.

{ul
 {- [start_date]: The start date for the first iteration.}
 {- [duration]: The duration of each iteration, in days.}
 {- [iterations]: Zero or more iterations for the field.}} *)
let make ~start_date ~duration ~(iterations : Types.project_v2_iteration list)
    () : t =
  Input.make
    [
      Input.field "startDate" Scalar.date start_date;
      Input.field "duration" Scalar.small_int duration;
      Input.field "iterations" (Jsont.list Input.jsont) iterations;
    ]
