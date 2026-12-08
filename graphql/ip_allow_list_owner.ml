(** The union [IpAllowListOwner].

Types that can own an IP allow list. *)

open Graphql_select

type t = Types.ip_allow_list_owner

(** [on_app sel] is [sel] on the objects of type [App], and [None] on the others. *)
let on_app (sel : ('a, Types.app) Selection.t) : ('a option, t) Selection.t =
  Field.on "App" [ "App" ] sel

(** [on_enterprise sel] is [sel] on the objects of type [Enterprise], and [None] on the others. *)
let on_enterprise (sel : ('a, Types.enterprise) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Enterprise" [ "Enterprise" ] sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(app : ('a, Types.app) Selection.t option)
    ?(enterprise : ('a, Types.enterprise) Selection.t option)
    ?(organization : ('a, Types.organization) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "App" [ "App" ]) app;
      Option.map (Field.case "Enterprise" [ "Enterprise" ]) enterprise;
      Option.map (Field.case "Organization" [ "Organization" ]) organization;
    ]
