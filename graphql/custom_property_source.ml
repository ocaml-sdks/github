(** The union [CustomPropertySource].

Sources which can have custom properties defined. *)

open Graphql_select

type t = Types.custom_property_source

(** [on_enterprise sel] is [sel] on the objects of type [Enterprise], and [None] on the others. *)
let on_enterprise (sel : ('a, Types.enterprise) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Enterprise" [ "Enterprise" ] sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(enterprise : ('a, Types.enterprise) Selection.t option)
    ?(organization : ('a, Types.organization) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Enterprise" [ "Enterprise" ]) enterprise;
      Option.map (Field.case "Organization" [ "Organization" ]) organization;
    ]
