(** The union [CreatedRepositoryOrRestrictedContribution].

Represents either a repository the viewer can access or a restricted contribution. *)

open Graphql_select

type t = Types.created_repository_or_restricted_contribution

(** [on_created_repository_contribution sel] is [sel] on the objects of type [CreatedRepositoryContribution], and [None] on the others. *)
let on_created_repository_contribution
    (sel : ('a, Types.created_repository_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CreatedRepositoryContribution"
    [ "CreatedRepositoryContribution" ]
    sel

(** [on_restricted_contribution sel] is [sel] on the objects of type [RestrictedContribution], and [None] on the others. *)
let on_restricted_contribution
    (sel : ('a, Types.restricted_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RestrictedContribution" [ "RestrictedContribution" ] sel

(** [on_contribution sel] is [sel] on the objects that implement [Contribution], and [None] on the others. *)
let on_contribution (sel : ('a, Types.contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Contribution"
    [ "CreatedRepositoryContribution"; "RestrictedContribution" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(created_repository_contribution :
       ('a, Types.created_repository_contribution) Selection.t option)
    ?(restricted_contribution :
       ('a, Types.restricted_contribution) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "CreatedRepositoryContribution"
           [ "CreatedRepositoryContribution" ])
        created_repository_contribution;
      Option.map
        (Field.case "RestrictedContribution" [ "RestrictedContribution" ])
        restricted_contribution;
    ]
