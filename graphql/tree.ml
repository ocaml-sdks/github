(** The object type [Tree].

Represents a Git tree. *)

open Graphql_select

type t = Types.tree

(** An abbreviated version of the Git object ID *)
let abbreviated_oid : (string, t) Selection.t =
  Field.scalar "abbreviatedOid" "String" Field.(non_null named) Jsont.string

(** The HTTP path for this Git object *)
let commit_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "commitResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this Git object *)
let commit_url : (Types.uri, t) Selection.t =
  Field.scalar "commitUrl" "URI" Field.(non_null named) Uri.jsont

(** A list of tree entries. *)
let entries (sel : ('a, Types.tree_entry) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "entries" "TreeEntry" Field.(list (non_null named)) sel

(** The Node ID of the Tree object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The Git object ID *)
let oid : (Types.git_object_id, t) Selection.t =
  Field.scalar "oid" "GitObjectID" Field.(non_null named) Git_object_id.jsont

(** The Repository the Git object belongs to *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel
