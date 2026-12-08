(** The object type [TeamMemberEdge].

Represents a user who is a member of a team. *)

open Graphql_select

type t = Types.team_member_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The HTTP path to the organization's member access page. *)
let member_access_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "memberAccessResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL to the organization's member access page. *)
let member_access_url : (Types.uri, t) Selection.t =
  Field.scalar "memberAccessUrl" "URI" Field.(non_null named) Uri.jsont

let node (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "User" Field.(non_null named) sel

(** The role the member has on the team. *)
let role : (Types.team_member_role, t) Selection.t =
  Field.scalar "role" "TeamMemberRole"
    Field.(non_null named)
    Team_member_role.jsont
