(** The input object [CommitAuthorEmailPatternParametersInput].

Parameters to be used for the commit_author_email_pattern rule *)

open Graphql_select

type t = Types.commit_author_email_pattern_parameters_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~operator ~pattern () |> clear_name]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [name]: How this rule appears when configuring it.}
 {- [negate]: If true, the rule will fail if the pattern matches.}
 {- [operator]: The operator to use for matching.}
 {- [pattern]: The pattern to match with.}} *)
let make ?name ?negate ~operator ~pattern () : t =
  Input.make
    [
      Input.opt "name" Jsont.string name;
      Input.opt "negate" Jsont.bool negate;
      Input.field "operator" Jsont.string operator;
      Input.field "pattern" Jsont.string pattern;
    ]

(** [clear_name t] is [t] with the field [name] set to [null], whatever [make] gave it. This is not the same as leaving [~name] out of [make]: see {!make}. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_negate t] is [t] with the field [negate] set to [null], whatever [make] gave it. This is not the same as leaving [~negate] out of [make]: see {!make}. *)
let clear_negate (t : t) : t = Input.clear "negate" t
