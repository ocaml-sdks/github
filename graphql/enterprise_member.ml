(** The union [EnterpriseMember].

An object that is a member of an enterprise. *)

open Graphql_select

type t = Types.enterprise_member

(** [on_enterprise_user_account sel] is [sel] on the objects of type [EnterpriseUserAccount], and [None] on the others. *)
let on_enterprise_user_account
    (sel : ('a, Types.enterprise_user_account) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseUserAccount" [ "EnterpriseUserAccount" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(enterprise_user_account :
       ('a, Types.enterprise_user_account) Selection.t option)
    ?(user : ('a, Types.user) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "EnterpriseUserAccount" [ "EnterpriseUserAccount" ])
        enterprise_user_account;
      Option.map (Field.case "User" [ "User" ]) user;
    ]
