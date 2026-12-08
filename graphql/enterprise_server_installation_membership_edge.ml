(** The object type [EnterpriseServerInstallationMembershipEdge].

An Enterprise Server installation that a user is a member of. *)

open Graphql_select

type t = Types.enterprise_server_installation_membership_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.enterprise_server_installation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "EnterpriseServerInstallation" Field.named sel

(** The role of the user in the enterprise membership. *)
let role : (Types.enterprise_user_account_membership_role, t) Selection.t =
  Field.scalar "role" "EnterpriseUserAccountMembershipRole"
    Field.(non_null named)
    Enterprise_user_account_membership_role.jsont
