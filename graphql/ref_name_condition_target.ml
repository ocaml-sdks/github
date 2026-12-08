(** The object type [RefNameConditionTarget].

Parameters to be used for the ref_name condition *)

open Graphql_select

type t = Types.ref_name_condition_target

(** Array of ref names or patterns to exclude. The condition will not pass if any of these patterns match. *)
let exclude : (string list, t) Selection.t =
  Field.scalar "exclude" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** Array of ref names or patterns to include. One of these patterns must match for the condition to pass. Also accepts [~DEFAULT_BRANCH] to include the default branch or [~ALL] to include all branches. *)
let include_ : (string list, t) Selection.t =
  Field.scalar "include" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string
