(** The object type [Tag].

Represents a Git tag. *)

open Graphql_select

type t = Types.tag

(** An abbreviated version of the Git object ID *)
let abbreviated_oid : (string, t) Selection.t =
  Field.scalar "abbreviatedOid" "String" Field.(non_null named) Jsont.string

(** The HTTP path for this Git object *)
let commit_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "commitResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this Git object *)
let commit_url : (Types.uri, t) Selection.t =
  Field.scalar "commitUrl" "URI" Field.(non_null named) Uri.jsont

(** The Node ID of the Tag object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The Git tag message. *)
let message : (string option, t) Selection.t =
  Field.scalar "message" "String" Field.named Jsont.string

(** The Git tag name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The Git object ID *)
let oid : (Types.git_object_id, t) Selection.t =
  Field.scalar "oid" "GitObjectID" Field.(non_null named) Git_object_id.jsont

(** The Repository the Git object belongs to *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** Details about the tag author. *)
let tagger (sel : ('a, Types.git_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "tagger" "GitActor" Field.named sel

(** The Git object the tag points to. *)
let target (sel : ('a, Types.git_object) Selection.t) : ('a, t) Selection.t =
  Field.obj "target" "GitObject" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [Tag] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Tag" sel ids
