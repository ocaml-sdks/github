(** The object type [UpdateParameters].

Only allow users with bypass permission to update matching refs. *)

open Graphql_select

type t = Types.update_parameters

(** Branch can pull changes from its upstream repository *)
let update_allows_fetch_and_merge : (bool, t) Selection.t =
  Field.scalar "updateAllowsFetchAndMerge" "Boolean"
    Field.(non_null named)
    Jsont.bool
