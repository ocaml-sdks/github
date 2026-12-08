(** The union [BranchActorAllowanceActor].

Types which can be actors for [BranchActorAllowance] objects. *)

open Graphql_select

type t = Types.branch_actor_allowance_actor

(** [on_app sel] is [sel] on the objects of type [App], and [None] on the others. *)
let on_app (sel : ('a, Types.app) Selection.t) : ('a option, t) Selection.t =
  Field.on "App" [ "App" ] sel

(** [on_team sel] is [sel] on the objects of type [Team], and [None] on the others. *)
let on_team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.on "Team" [ "Team" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(app : ('a, Types.app) Selection.t option)
    ?(team : ('a, Types.team) Selection.t option)
    ?(user : ('a, Types.user) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "App" [ "App" ]) app;
      Option.map (Field.case "Team" [ "Team" ]) team;
      Option.map (Field.case "User" [ "User" ]) user;
    ]
