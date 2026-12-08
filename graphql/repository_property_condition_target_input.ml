(** The input object [RepositoryPropertyConditionTargetInput].

Parameters to be used for the repository_property condition *)

open Graphql_select

type t = Types.repository_property_condition_target_input

(** [make ()] is the input object with the fields given.

{ul
 {- [exclude]: Array of repository properties that must not match.}
 {- [include_]: Array of repository properties that must match}} *)
let make ~(exclude : Types.property_target_definition_input list)
    ~(include_ : Types.property_target_definition_input list) () : t =
  Input.make
    [
      Input.field "exclude" (Jsont.list Input.jsont) exclude;
      Input.field "include" (Jsont.list Input.jsont) include_;
    ]
