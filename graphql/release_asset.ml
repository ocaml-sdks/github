(** The object type [ReleaseAsset].

A release asset contains the content for a release asset. *)

open Graphql_select

type t = Types.release_asset

(** The asset's content-type *)
let content_type : (string, t) Selection.t =
  Field.scalar "contentType" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The SHA256 digest of the asset *)
let digest : (string option, t) Selection.t =
  Field.scalar "digest" "String" Field.named Jsont.string

(** The number of times this asset was downloaded *)
let download_count : (int, t) Selection.t =
  Field.scalar "downloadCount" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the URL where you can download the release asset via the browser. *)
let download_url : (Types.uri, t) Selection.t =
  Field.scalar "downloadUrl" "URI" Field.(non_null named) Uri.jsont

(** The Node ID of the ReleaseAsset object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the title of the release asset. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Release that the asset is associated with *)
let release (sel : ('a, Types.release) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "release" "Release" Field.named sel

(** The size (in bytes) of the asset *)
let size : (int64, t) Selection.t =
  Field.scalar "size" "Int" Field.(non_null named) Scalar.int

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The user that performed the upload *)
let uploaded_by (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "uploadedBy" "User" Field.(non_null named) sel

(** Identifies the URL of the release asset. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [ReleaseAsset] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ReleaseAsset" sel ids
