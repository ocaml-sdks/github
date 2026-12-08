(** The union [PinnableItem].

Types that can be pinned to a profile page. *)

open Graphql_select

type t = Types.pinnable_item

(** [on_gist sel] is [sel] on the objects of type [Gist], and [None] on the others. *)
let on_gist (sel : ('a, Types.gist) Selection.t) : ('a option, t) Selection.t =
  Field.on "Gist" [ "Gist" ] sel

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(gist : ('a, Types.gist) Selection.t option)
    ?(repository : ('a, Types.repository) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Gist" [ "Gist" ]) gist;
      Option.map (Field.case "Repository" [ "Repository" ]) repository;
    ]
