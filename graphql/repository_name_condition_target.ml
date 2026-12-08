(** The object type [RepositoryNameConditionTarget].

Parameters to be used for the repository_name condition *)

open Graphql_select

type t = Types.repository_name_condition_target

(** Array of repository names or patterns to exclude. The condition will not pass if any of these patterns match. *)
let exclude : (string list, t) Selection.t =
  Field.scalar "exclude" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** Array of repository names or patterns to include. One of these patterns must match for the condition to pass. Also accepts [~ALL] to include all repositories. *)
let include_ : (string list, t) Selection.t =
  Field.scalar "include" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** Target changes that match these patterns will be prevented except by those with bypass permissions. *)
let protected : (bool, t) Selection.t =
  Field.scalar "protected" "Boolean" Field.(non_null named) Jsont.bool
