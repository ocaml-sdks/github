(** The input object [RepositoryIdConditionTargetInput].

Parameters to be used for the repository_id condition *)

open Graphql_select

type t = Types.repository_id_condition_target_input

(** [make ()] is the input object with the fields given.

{ul
 {- [repository_ids]: One of these repo IDs must match the repo.}} *)
let make ~repository_ids () : t =
  Input.make
    [ Input.field "repositoryIds" (Jsont.list Id.jsont) repository_ids ]
