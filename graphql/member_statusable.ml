(** The interface [MemberStatusable].

Entities that have members who can set status messages. *)

open Graphql_select

type t = Types.member_statusable

(** Get the status messages members of this entity have set that are either public or visible only to the organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for user statuses returned from the connection.}} *)
let member_statuses ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.user_status_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "memberStatuses" "UserStatusConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "UserStatusOrder" Input.jsont
          (order_by : Types.user_status_order option);
      ]
    sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_team sel] is [sel] on the objects of type [Team], and [None] on the others. *)
let on_team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.on "Team" [ "Team" ] sel
