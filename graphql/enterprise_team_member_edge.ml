(** The object type [EnterpriseTeamMemberEdge].

Represents a user who is a member of an enterprise team. *)

open Graphql_select

type t = Types.enterprise_team_member_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

let node (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "node" "User" Field.named sel
