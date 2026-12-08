(** The object type [OrganizationEnterpriseOwnerEdge].

An enterprise owner in the context of an organization that is part of the enterprise. *)

open Graphql_select

type t = Types.organization_enterprise_owner_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "node" "User" Field.named sel

(** The role of the owner with respect to the organization. *)
let organization_role : (Types.role_in_organization, t) Selection.t =
  Field.scalar "organizationRole" "RoleInOrganization"
    Field.(non_null named)
    Role_in_organization.jsont
