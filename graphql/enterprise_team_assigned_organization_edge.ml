(** The object type [EnterpriseTeamAssignedOrganizationEdge].

Represents an organization that an enterprise team is assigned to. *)

open Graphql_select

type t = Types.enterprise_team_assigned_organization_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

let node (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "Organization" Field.named sel
