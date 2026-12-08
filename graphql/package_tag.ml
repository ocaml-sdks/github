(** The object type [PackageTag].

A version tag contains the mapping between a tag name and a version. *)

open Graphql_select

type t = Types.package_tag

(** The Node ID of the PackageTag object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the tag name of the version. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Version that the tag is associated with. *)
let version (sel : ('a, Types.package_version) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "version" "PackageVersion" Field.named sel
