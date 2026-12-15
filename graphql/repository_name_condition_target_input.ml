(** The input object [RepositoryNameConditionTargetInput].

Parameters to be used for the repository_name condition *)

open Graphql_select

type t = Types.repository_name_condition_target_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~exclude ~include_ () |> clear_protected]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_protected t] is [t] with the field [protected] set to [null], whatever [make] gave it. This is not the same as leaving [~protected] out of [make]: see {!make}. *)
let clear_protected (t : t) : t = Input.clear "protected" t
