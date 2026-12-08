(** The object type [PermissionSource].

A level of permission and source for a user's access to a repository. *)

open Graphql_select

type t = Types.permission_source

(** The organization the repository belongs to. *)
let organization (sel : ('a, Types.organization) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "organization" "Organization" Field.(non_null named) sel

(** The level of access this source has granted to the user. *)
let permission : (Types.default_repository_permission_field, t) Selection.t =
  Field.scalar "permission" "DefaultRepositoryPermissionField"
    Field.(non_null named)
    Default_repository_permission_field.jsont

(** The name of the role this source has granted to the user. *)
let role_name : (string option, t) Selection.t =
  Field.scalar "roleName" "String" Field.named Jsont.string

(** The source of this permission. *)
let source (sel : ('a, Types.permission_granter) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "source" "PermissionGranter" Field.(non_null named) sel
