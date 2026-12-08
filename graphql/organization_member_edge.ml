(** The object type [OrganizationMemberEdge].

Represents a user within an organization. *)

open Graphql_select

type t = Types.organization_member_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** Whether the organization member has two factor enabled or not. Returns null if information is not available to viewer. *)
let has_two_factor_enabled : (bool option, t) Selection.t =
  Field.scalar "hasTwoFactorEnabled" "Boolean" Field.named Jsont.bool

(** The item at the end of the edge. *)
let node (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "node" "User" Field.named sel

(** The role this user has in the organization. *)
let role : (Types.organization_member_role option, t) Selection.t =
  Field.scalar "role" "OrganizationMemberRole" Field.named
    Organization_member_role.jsont
