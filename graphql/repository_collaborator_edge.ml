(** The object type [RepositoryCollaboratorEdge].

Represents a user who is a collaborator of a repository. *)

open Graphql_select

type t = Types.repository_collaborator_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

let node (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "User" Field.(non_null named) sel

(** The permission the user has on the repository. *)
let permission : (Types.repository_permission, t) Selection.t =
  Field.scalar "permission" "RepositoryPermission"
    Field.(non_null named)
    Repository_permission.jsont

(** A list of sources for the user's access to the repository. *)
let permission_sources (sel : ('a, Types.permission_source) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "permissionSources" "PermissionSource"
    Field.(list (non_null named))
    sel
