(** The object type [EnterpriseAdministratorEdge].

A User who is an administrator of an enterprise. *)

open Graphql_select

type t = Types.enterprise_administrator_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "node" "User" Field.named sel

(** The role of the administrator. *)
let role : (Types.enterprise_administrator_role, t) Selection.t =
  Field.scalar "role" "EnterpriseAdministratorRole"
    Field.(non_null named)
    Enterprise_administrator_role.jsont
