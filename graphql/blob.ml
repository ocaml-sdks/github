(** The object type [Blob].

Represents a Git blob. *)

open Graphql_select

type t = Types.blob

(** An abbreviated version of the Git object ID *)
let abbreviated_oid : (string, t) Selection.t =
  Field.scalar "abbreviatedOid" "String" Field.(non_null named) Jsont.string

(** Byte size of Blob object *)
let byte_size : (int64, t) Selection.t =
  Field.scalar "byteSize" "Int" Field.(non_null named) Scalar.int

(** The HTTP path for this Git object *)
let commit_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "commitResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this Git object *)
let commit_url : (Types.uri, t) Selection.t =
  Field.scalar "commitUrl" "URI" Field.(non_null named) Uri.jsont

(** The Node ID of the Blob object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Indicates whether the Blob is binary or text. Returns null if unable to determine the encoding. *)
let is_binary : (bool option, t) Selection.t =
  Field.scalar "isBinary" "Boolean" Field.named Jsont.bool

(** Indicates whether the contents is truncated *)
let is_truncated : (bool, t) Selection.t =
  Field.scalar "isTruncated" "Boolean" Field.(non_null named) Jsont.bool

(** The Git object ID *)
let oid : (Types.git_object_id, t) Selection.t =
  Field.scalar "oid" "GitObjectID" Field.(non_null named) Git_object_id.jsont

(** The Repository the Git object belongs to *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** UTF8 text data or null if the Blob is binary *)
let text : (string option, t) Selection.t =
  Field.scalar "text" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [Blob] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Blob" sel ids
