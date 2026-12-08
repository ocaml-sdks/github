(** The object type [EnterpriseOutsideCollaboratorEdge].

A User who is an outside collaborator of an enterprise through one or more organizations. *)

open Graphql_select

type t = Types.enterprise_outside_collaborator_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "node" "User" Field.named sel

(** The enterprise organization repositories this user is a member of.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for repositories.}} *)
let repositories ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.enterprise_repository_info_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositories" "EnterpriseRepositoryInfoConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "RepositoryOrder" Input.jsont
          (order_by : Types.repository_order option);
      ]
    sel
