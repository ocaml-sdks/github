(** The object type [Submodule].

A pointer to a repository at a specific revision embedded inside another repository. *)

open Graphql_select

type t = Types.submodule

(** The branch of the upstream submodule for tracking updates *)
let branch : (string option, t) Selection.t =
  Field.scalar "branch" "String" Field.named Jsont.string

(** The git URL of the submodule repository *)
let git_url : (Types.uri, t) Selection.t =
  Field.scalar "gitUrl" "URI" Field.(non_null named) Uri.jsont

(** The name of the submodule in .gitmodules *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The name of the submodule in .gitmodules (Base64-encoded) *)
let name_raw : (Types.base64_string, t) Selection.t =
  Field.scalar "nameRaw" "Base64String"
    Field.(non_null named)
    Base64_string.jsont

(** The path in the superproject that this submodule is located in *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** The path in the superproject that this submodule is located in (Base64-encoded) *)
let path_raw : (Types.base64_string, t) Selection.t =
  Field.scalar "pathRaw" "Base64String"
    Field.(non_null named)
    Base64_string.jsont

(** The commit revision of the subproject repository being tracked by the submodule *)
let subproject_commit_oid : (Types.git_object_id option, t) Selection.t =
  Field.scalar "subprojectCommitOid" "GitObjectID" Field.named
    Git_object_id.jsont
