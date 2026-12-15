(** The input object [ProjectV2Filters].

Ways in which to filter lists of projects. *)

open Graphql_select

type t = Types.project_v2_filters

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_state]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [state]: List project v2 filtered by the state given.}} *)
let make ?state () : t =
  Input.make [ Input.opt "state" Project_v2_state.jsont state ]

(** [clear_state t] is [t] with the field [state] set to [null], whatever [make] gave it. This is not the same as leaving [~state] out of [make]: see {!make}. *)
let clear_state (t : t) : t = Input.clear "state" t
