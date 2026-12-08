(** The union [PermissionGranter].

Types that can grant permissions on a repository to a user *)

open Graphql_select

type t = Types.permission_granter

(** [on_enterprise_team sel] is [sel] on the objects of type [EnterpriseTeam], and [None] on the others. *)
let on_enterprise_team (sel : ('a, Types.enterprise_team) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseTeam" [ "EnterpriseTeam" ] sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

(** [on_team sel] is [sel] on the objects of type [Team], and [None] on the others. *)
let on_team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.on "Team" [ "Team" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(enterprise_team : ('a, Types.enterprise_team) Selection.t option)
    ?(organization : ('a, Types.organization) Selection.t option)
    ?(repository : ('a, Types.repository) Selection.t option)
    ?(team : ('a, Types.team) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "EnterpriseTeam" [ "EnterpriseTeam" ])
        enterprise_team;
      Option.map (Field.case "Organization" [ "Organization" ]) organization;
      Option.map (Field.case "Repository" [ "Repository" ]) repository;
      Option.map (Field.case "Team" [ "Team" ]) team;
    ]
