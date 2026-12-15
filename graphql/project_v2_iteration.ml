(** The input object [ProjectV2Iteration].

Represents an iteration *)

open Graphql_select

type t = Types.project_v2_iteration

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~start_date ~duration ~title () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: The ID of an existing iteration. Include this to preserve the iteration's identity during replacement updates.}
 {- [start_date]: The start date for the iteration.}
 {- [duration]: The duration of the iteration, in days.}
 {- [title]: The title for the iteration.}} *)
let make ?id ~start_date ~duration ~title () : t =
  Input.make
    [
      Input.opt "id" Jsont.string id;
      Input.field "startDate" Scalar.date start_date;
      Input.field "duration" Scalar.small_int duration;
      Input.field "title" Jsont.string title;
    ]

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t
