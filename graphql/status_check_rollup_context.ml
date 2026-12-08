(** The union [StatusCheckRollupContext].

Types that can be inside a StatusCheckRollup context. *)

open Graphql_select

type t = Types.status_check_rollup_context

(** [on_check_run sel] is [sel] on the objects of type [CheckRun], and [None] on the others. *)
let on_check_run (sel : ('a, Types.check_run) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CheckRun" [ "CheckRun" ] sel

(** [on_status_context sel] is [sel] on the objects of type [StatusContext], and [None] on the others. *)
let on_status_context (sel : ('a, Types.status_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "StatusContext" [ "StatusContext" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(check_run : ('a, Types.check_run) Selection.t option)
    ?(status_context : ('a, Types.status_context) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "CheckRun" [ "CheckRun" ]) check_run;
      Option.map (Field.case "StatusContext" [ "StatusContext" ]) status_context;
    ]
