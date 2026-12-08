(** The object type [RepositoryPropertyConditionTarget].

Parameters to be used for the repository_property condition *)

open Graphql_select

type t = Types.repository_property_condition_target

(** Array of repository properties that must not match. *)
let exclude (sel : ('a, Types.property_target_definition) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "exclude" "PropertyTargetDefinition"
    Field.(non_null (list (non_null named)))
    sel

(** Array of repository properties that must match *)
let include_ (sel : ('a, Types.property_target_definition) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "include" "PropertyTargetDefinition"
    Field.(non_null (list (non_null named)))
    sel
