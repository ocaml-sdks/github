(** The union [Closer].

The object which triggered a [ClosedEvent]. *)

open Graphql_select

type t = Types.closer

(** [on_commit sel] is [sel] on the objects of type [Commit], and [None] on the others. *)
let on_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Commit" [ "Commit" ] sel

(** [on_project_v2 sel] is [sel] on the objects of type [ProjectV2], and [None] on the others. *)
let on_project_v2 (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2" [ "ProjectV2" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(commit : ('a, Types.commit) Selection.t option)
    ?(project_v2 : ('a, Types.project_v2) Selection.t option)
    ?(pull_request : ('a, Types.pull_request) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Commit" [ "Commit" ]) commit;
      Option.map (Field.case "ProjectV2" [ "ProjectV2" ]) project_v2;
      Option.map (Field.case "PullRequest" [ "PullRequest" ]) pull_request;
    ]
