(** The object type [OrgRestoreMemberMembershipRepositoryAuditEntryData].

Metadata for a repository membership for org.restore_member actions *)

open Graphql_select

type t = Types.org_restore_member_membership_repository_audit_entry_data

(** The repository associated with the action *)
let repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named sel

(** The name of the repository *)
let repository_name : (string option, t) Selection.t =
  Field.scalar "repositoryName" "String" Field.named Jsont.string

(** The HTTP path for the repository *)
let repository_resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "repositoryResourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for the repository *)
let repository_url : (Types.uri option, t) Selection.t =
  Field.scalar "repositoryUrl" "URI" Field.named Uri.jsont
