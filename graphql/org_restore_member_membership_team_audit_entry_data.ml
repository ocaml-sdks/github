(** The object type [OrgRestoreMemberMembershipTeamAuditEntryData].

Metadata for a team membership for org.restore_member actions *)

open Graphql_select

type t = Types.org_restore_member_membership_team_audit_entry_data

(** The team associated with the action *)
let team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.obj "team" "Team" Field.named sel

(** The name of the team *)
let team_name : (string option, t) Selection.t =
  Field.scalar "teamName" "String" Field.named Jsont.string

(** The HTTP path for this team *)
let team_resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "teamResourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for this team *)
let team_url : (Types.uri option, t) Selection.t =
  Field.scalar "teamUrl" "URI" Field.named Uri.jsont
