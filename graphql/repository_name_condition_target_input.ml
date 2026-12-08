(** The input object [RepositoryNameConditionTargetInput].

Parameters to be used for the repository_name condition *)

open Graphql_select

type t = Types.repository_name_condition_target_input

(** [make ()] is the input object with the fields given.

{ul
 {- [exclude]: Array of repository names or patterns to exclude. The condition will not pass if any of these patterns match.}
 {- [include_]: Array of repository names or patterns to include. One of these patterns must match for the condition to pass. Also accepts [~ALL] to include all repositories.}
 {- [protected]: Target changes that match these patterns will be prevented except by those with bypass permissions.}} *)
let make ~exclude ~include_ ?protected () : t =
  Input.make
    [
      Input.field "exclude" (Jsont.list Jsont.string) exclude;
      Input.field "include" (Jsont.list Jsont.string) include_;
      Input.opt "protected" Jsont.bool protected;
    ]

(** [clear_protected t] is [t] with [protected] set to [null]. *)
let clear_protected (t : t) : t = Input.clear "protected" t
