(** The input object [ProjectV2Filters].

Ways in which to filter lists of projects. *)

open Graphql_select

type t = Types.project_v2_filters

(** [make ()] is the input object with the fields given.

{ul
 {- [state]: List project v2 filtered by the state given.}} *)
let make ?state () : t =
  Input.make [ Input.opt "state" Project_v2_state.jsont state ]

(** [clear_state t] is [t] with [state] set to [null]. *)
let clear_state (t : t) : t = Input.clear "state" t
