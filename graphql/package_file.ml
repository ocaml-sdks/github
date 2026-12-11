(** The object type [PackageFile].

A file in a package version. *)

open Graphql_select

type t = Types.package_file

(** The Node ID of the PackageFile object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** MD5 hash of the file. *)
let md5 : (string option, t) Selection.t =
  Field.scalar "md5" "String" Field.named Jsont.string

(** Name of the file. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The package version this file belongs to. *)
let package_version (sel : ('a, Types.package_version) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "packageVersion" "PackageVersion" Field.named sel

(** SHA1 hash of the file. *)
let sha1 : (string option, t) Selection.t =
  Field.scalar "sha1" "String" Field.named Jsont.string

(** SHA256 hash of the file. *)
let sha256 : (string option, t) Selection.t =
  Field.scalar "sha256" "String" Field.named Jsont.string

(** Size of the file in bytes. *)
let size : (int64 option, t) Selection.t =
  Field.scalar "size" "Int" Field.named Scalar.int

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** URL to download the asset. *)
let url : (Types.uri option, t) Selection.t =
  Field.scalar "url" "URI" Field.named Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [PackageFile] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PackageFile" sel ids
