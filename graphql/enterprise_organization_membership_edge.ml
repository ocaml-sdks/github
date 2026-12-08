(** The object type [EnterpriseOrganizationMembershipEdge].

An enterprise organization that a user is a member of. *)

open Graphql_select

type t = Types.enterprise_organization_membership_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "Organization" Field.named sel

(** The role of the user in the enterprise membership. *)
let role : (Types.enterprise_user_account_membership_role, t) Selection.t =
  Field.scalar "role" "EnterpriseUserAccountMembershipRole"
    Field.(non_null named)
    Enterprise_user_account_membership_role.jsont
