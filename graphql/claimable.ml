(** The union [Claimable].

An object which can have its data claimed or claim data from another. *)

open Graphql_select

type t = Types.claimable

(** [on_mannequin sel] is [sel] on the objects of type [Mannequin], and [None] on the others. *)
let on_mannequin (sel : ('a, Types.mannequin) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Mannequin" [ "Mannequin" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(mannequin : ('a, Types.mannequin) Selection.t option)
    ?(user : ('a, Types.user) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Mannequin" [ "Mannequin" ]) mannequin;
      Option.map (Field.case "User" [ "User" ]) user;
    ]
