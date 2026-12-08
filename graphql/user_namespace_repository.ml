(** The object type [UserNamespaceRepository].

A repository owned by an Enterprise Managed user. *)

open Graphql_select

type t = Types.user_namespace_repository

(** The Node ID of the UserNamespaceRepository object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the repository. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The repository's name with owner. *)
let name_with_owner : (string, t) Selection.t =
  Field.scalar "nameWithOwner" "String" Field.(non_null named) Jsont.string

(** The user owner of the repository. *)
let owner (sel : ('a, Types.repository_owner) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "owner" "RepositoryOwner" Field.(non_null named) sel
