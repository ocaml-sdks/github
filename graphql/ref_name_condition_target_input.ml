(** The input object [RefNameConditionTargetInput].

Parameters to be used for the ref_name condition *)

open Graphql_select

type t = Types.ref_name_condition_target_input

(** [make ()] is the input object with the fields given.

{ul
 {- [exclude]: Array of ref names or patterns to exclude. The condition will not pass if any of these patterns match.}
 {- [include_]: Array of ref names or patterns to include. One of these patterns must match for the condition to pass. Also accepts [~DEFAULT_BRANCH] to include the default branch or [~ALL] to include all branches.}} *)
let make ~exclude ~include_ () : t =
  Input.make
    [
      Input.field "exclude" (Jsont.list Jsont.string) exclude;
      Input.field "include" (Jsont.list Jsont.string) include_;
    ]
