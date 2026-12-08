(** The input object [CommitAuthorEmailPatternParametersInput].

Parameters to be used for the commit_author_email_pattern rule *)

open Graphql_select

type t = Types.commit_author_email_pattern_parameters_input

(** [make ()] is the input object with the fields given.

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

(** [clear_name t] is [t] with [name] set to [null]. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_negate t] is [t] with [negate] set to [null]. *)
let clear_negate (t : t) : t = Input.clear "negate" t
