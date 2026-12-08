(** The object type [RepositoryIdConditionTarget].

Parameters to be used for the repository_id condition *)

open Graphql_select

type t = Types.repository_id_condition_target

(** One of these repo IDs must match the repo. *)
let repository_ids : (Types.any Id.t list, t) Selection.t =
  Field.scalar "repositoryIds" "ID"
    Field.(non_null (list (non_null named)))
    Id.jsont
