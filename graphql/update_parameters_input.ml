(** The input object [UpdateParametersInput].

Only allow users with bypass permission to update matching refs. *)

open Graphql_select

type t = Types.update_parameters_input

(** [make ()] is the input object with the fields given.

{ul
 {- [update_allows_fetch_and_merge]: Branch can pull changes from its upstream repository}} *)
let make ~update_allows_fetch_and_merge () : t =
  Input.make
    [
      Input.field "updateAllowsFetchAndMerge" Jsont.bool
        update_allows_fetch_and_merge;
    ]
