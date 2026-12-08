(** The input object [ProjectV2Iteration].

Represents an iteration *)

open Graphql_select

type t = Types.project_v2_iteration

(** [make ()] is the input object with the fields given.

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

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t
